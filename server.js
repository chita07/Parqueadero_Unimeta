import http from 'node:http';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import anprHandler from './api/anpr.js';

const root = path.dirname(fileURLToPath(import.meta.url));
const port = Number(process.env.PORT || 3000);
const maxBodyBytes = 10 * 1024 * 1024;

// Carga opcional de .env para desarrollo local. Las variables del sistema
// siempre tienen prioridad y el archivo .env no se sirve como recurso web.
const envPath = path.join(root, '.env');
if (fs.existsSync(envPath)) {
    for (const line of fs.readFileSync(envPath, 'utf8').split(/\r?\n/)) {
        const match = line.match(/^\s*([A-Z_][A-Z0-9_]*)\s*=\s*(.*?)\s*$/);
        if (match && !process.env[match[1]]) process.env[match[1]] = match[2].replace(/^['"]|['"]$/g, '');
    }
}

const mimeTypes = {
    '.html': 'text/html; charset=utf-8',
    '.js': 'text/javascript; charset=utf-8',
    '.css': 'text/css; charset=utf-8',
    '.json': 'application/json; charset=utf-8',
    '.png': 'image/png',
    '.jpg': 'image/jpeg',
    '.jpeg': 'image/jpeg',
    '.gif': 'image/gif',
    '.svg': 'image/svg+xml'
};

function send(res, status, body, contentType = 'text/plain; charset=utf-8') {
    res.writeHead(status, { 'Content-Type': contentType, 'Cache-Control': 'no-store' });
    res.end(body);
}

function createApiResponse(res) {
    let statusCode = 200;
    const headers = {};
    return {
        setHeader(name, value) { headers[name] = value; },
        status(code) { statusCode = code; return this; },
        json(payload) {
            res.writeHead(statusCode, { ...headers, 'Content-Type': 'application/json; charset=utf-8' });
            res.end(JSON.stringify(payload));
        },
        end(body = '') {
            res.writeHead(statusCode, headers);
            res.end(body);
        }
    };
}

async function handleApi(req, res) {
    let body = '';
    for await (const chunk of req) {
        body += chunk;
        if (Buffer.byteLength(body) > maxBodyBytes) {
            send(res, 413, JSON.stringify({ error: 'La imagen supera el límite de 10 MB.' }), 'application/json; charset=utf-8');
            req.destroy();
            return;
        }
    }

    let parsedBody = body;
    if (body && req.headers['content-type']?.includes('application/json')) {
        try { parsedBody = JSON.parse(body); } catch { parsedBody = body; }
    }

    try {
        await anprHandler({ ...req, body: parsedBody }, createApiResponse(res));
    } catch (error) {
        console.error('Error en servidor local:', error);
        send(res, 500, JSON.stringify({ error: 'Error interno del servidor local.' }), 'application/json; charset=utf-8');
    }
}

const server = http.createServer((req, res) => {
    const requestPath = decodeURIComponent((req.url || '/').split('?')[0]);
    if (requestPath === '/api/anpr') {
        handleApi(req, res);
        return;
    }

    if (req.method !== 'GET' && req.method !== 'HEAD') {
        send(res, 405, 'Método no permitido.');
        return;
    }

    const relative = requestPath === '/' ? '/index.html' : requestPath;
    const filePath = path.resolve(root, `.${relative}`);
    if (!filePath.startsWith(`${root}${path.sep}`) || filePath === path.join(root, '.env') || !fs.existsSync(filePath)) {
        send(res, 404, 'Recurso no encontrado.');
        return;
    }

    const stat = fs.statSync(filePath);
    if (!stat.isFile()) {
        send(res, 404, 'Recurso no encontrado.');
        return;
    }

    res.writeHead(200, {
        'Content-Type': mimeTypes[path.extname(filePath).toLowerCase()] || 'application/octet-stream',
        'Cache-Control': 'no-cache'
    });
    if (req.method === 'HEAD') res.end();
    else fs.createReadStream(filePath).pipe(res);
});

server.listen(port, () => {
    console.log(`UNIPARKING disponible en http://localhost:${port}`);
    if (!process.env.GROQ_API_KEY) console.warn('GROQ_API_KEY no configurada: ANPR usará Tesseract.js local.');
});
