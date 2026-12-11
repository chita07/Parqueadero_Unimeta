const TOTAL_ESPACIOS_MONITOR = 33;
const REFRESCO_MONITOR_MS = 5000;

const ZONAS_MONITOR = [
    { clase: 'monitor-zone-a', etiqueta: 'Zona A', espacios: [1, 2, 3, 4] },
    { clase: 'monitor-zone-b', etiqueta: 'Zona B', espacios: [5, 6, 7, 8, 9] },
    { clase: 'monitor-zone-c', etiqueta: 'Zona C', espacios: Array.from({ length: 13 }, (_, i) => i + 10) },
    { clase: 'monitor-zone-d', etiqueta: 'Zona D', espacios: [23, 24, 25] },
    { clase: 'monitor-zone-e', etiqueta: 'Zona E', espacios: [26, 27, 28, 29, 30] },
    { clase: 'monitor-zone-f', etiqueta: 'Zona F', espacios: [31, 32, 33] }
];

let ocupacionMonitor = {};
let actualizacionEnCurso = false;

document.addEventListener('DOMContentLoaded', async () => {
    construirMapaMonitor();
    actualizarRelojMonitor();
    setInterval(actualizarRelojMonitor, 1000);
    document.getElementById('btn-monitor-fullscreen')?.addEventListener('click', alternarPantallaCompleta);
    document.addEventListener('fullscreenchange', actualizarBotonPantallaCompleta);

    try {
        await parkingDB.ready();
        await actualizarMonitor();
    } catch (error) {
        mostrarEstadoMonitor('No se pudo cargar el mapa local', false);
        console.error('Error inicializando monitor:', error);
    }
    setInterval(actualizarMonitor, REFRESCO_MONITOR_MS);

    if (window.BroadcastChannel) {
        const canal = new BroadcastChannel('unimeta_channel');
        canal.onmessage = () => actualizarMonitor();
    }
    window.addEventListener('online', actualizarMonitor);
    window.addEventListener('offline', () => mostrarEstadoMonitor('Sin conexión · datos locales', false));
});

function construirMapaMonitor() {
    const mapa = document.getElementById('monitor-parqueadero');
    if (!mapa) return;
    for (const zona of ZONAS_MONITOR) {
        const zonaEl = document.createElement('div');
        zonaEl.className = `monitor-zone ${zona.clase}`;
        zonaEl.dataset.label = zona.etiqueta;
        for (const numero of zona.espacios) {
            const espacio = document.createElement('div');
            espacio.className = 'monitor-slot free';
            espacio.dataset.numero = String(numero);
            espacio.innerHTML = `<span class="slot-number">${numero}</span><span class="slot-plate"></span>`;
            zonaEl.appendChild(espacio);
        }
        mapa.appendChild(zonaEl);
    }
    const ascensor = document.createElement('div');
    ascensor.className = 'monitor-elevator';
    ascensor.innerHTML = '<span>▥</span><small>Ascensor</small>';
    mapa.appendChild(ascensor);
    const columna = document.createElement('div');
    columna.className = 'monitor-column';
    mapa.appendChild(columna);
    const entrada = document.createElement('div');
    entrada.className = 'monitor-entry';
    entrada.innerHTML = '<span>↑</span> ENTRADA';
    mapa.appendChild(entrada);
}

async function actualizarMonitor() {
    if (actualizacionEnCurso || !window.parkingDB) return;
    actualizacionEnCurso = true;
    try {
        if (parkingDB.isOnline()) await parkingDB.syncNow();
        const records = await parkingDB.all('estancias');
        ocupacionMonitor = {};
        records.filter(record => !record.salida_at && record.espacio_numero).forEach(record => {
            ocupacionMonitor[Number(record.espacio_numero)] = record;
        });
        renderizarMonitor();
        mostrarEstadoMonitor(parkingDB.isOnline() ? 'En línea · sincronizado' : 'Sin conexión · datos locales', parkingDB.isOnline());
        document.getElementById('monitor-last-update').textContent = `Actualizado ${new Date().toLocaleTimeString('es-CO')}`;
    } catch (error) {
        mostrarEstadoMonitor('No se pudo actualizar · mostrando último estado', false);
        console.warn('Error actualizando monitor de plazas:', error);
    } finally {
        actualizacionEnCurso = false;
    }
}

function renderizarMonitor() {
    let ocupadas = 0;
    document.querySelectorAll('.monitor-slot').forEach(slot => {
        const numero = Number(slot.dataset.numero);
        const entry = ocupacionMonitor[numero];
        slot.classList.toggle('busy', Boolean(entry));
        slot.classList.toggle('free', !entry);
        const plateEl = slot.querySelector('.slot-plate');
        if (plateEl) plateEl.textContent = entry?.placa || '';
        slot.title = entry ? `Ocupada · ${entry.placa || 'sin placa'}` : `Plaza ${numero} libre`;
        if (entry) ocupadas++;
    });
    document.getElementById('monitor-libres').textContent = TOTAL_ESPACIOS_MONITOR - ocupadas;
    document.getElementById('monitor-ocupadas').textContent = ocupadas;
    document.getElementById('monitor-total').textContent = TOTAL_ESPACIOS_MONITOR;
}

function mostrarEstadoMonitor(texto, online) {
    const estado = document.getElementById('monitor-connection');
    if (!estado) return;
    estado.textContent = `● ${texto}`;
    estado.style.color = online ? '#fff' : '#ffd166';
}

function actualizarRelojMonitor() {
    const reloj = document.getElementById('monitor-clock');
    if (reloj) reloj.textContent = new Date().toLocaleTimeString('es-CO', { hour12: false });
}

async function alternarPantallaCompleta() {
    try {
        if (document.fullscreenElement) await document.exitFullscreen();
        else await document.documentElement.requestFullscreen();
    } catch (error) { console.warn('Pantalla completa no disponible:', error); }
}

function actualizarBotonPantallaCompleta() {
    const boton = document.getElementById('btn-monitor-fullscreen');
    if (boton) boton.textContent = document.fullscreenElement ? '× Salir de pantalla completa' : '⛶ Pantalla completa';
}
