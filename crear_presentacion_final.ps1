$ErrorActionPreference = 'Stop'

function Rgb([int]$r, [int]$g, [int]$b) { return ($r + ($g -shl 8) + ($b -shl 16)) }

$root = (Get-Location).Path
$guide = Join-Path $root 'presentacion guia\ANDRES_MARTINES_Y_NELSON_REINA_DISEÑO_SISTEMA_MEDICION.pptx'
$out = Join-Path $root 'PRESENTACION_FINAL_UNIPARKING.pptx'
$evidence = Join-Path $root 'tests_automatizados\evidencias'
$projectImages = Join-Path $root 'imagenes\imagenes proyecto'
$logoWhite = Join-Path $root 'imagenes\logo_unimeta.png'

Copy-Item -LiteralPath $guide -Destination $out -Force

$pp = New-Object -ComObject PowerPoint.Application
$pres = $pp.Presentations.Open($out, $false, $false, $false)

$red = Rgb 230 6 19
$yellow = Rgb 255 211 26
$dark = Rgb 35 38 42
$gray = Rgb 242 242 242
$mid = Rgb 100 100 100
$white = Rgb 255 255 255
$green = Rgb 32 150 90

function Set-Text($shape, [string]$text, [float]$size = 18, [int]$color = $dark, [bool]$bold = $false, [int]$align = 1) {
    $text = $text -replace '\\n', [Environment]::NewLine
    $shape.TextFrame.TextRange.Text = $text
    $shape.TextFrame.WordWrap = -1
    $shape.TextFrame.MarginLeft = 5
    $shape.TextFrame.MarginRight = 5
    $shape.TextFrame.MarginTop = 3
    $shape.TextFrame.MarginBottom = 3
    $shape.TextFrame.VerticalAnchor = 1
    $shape.TextFrame.TextRange.Font.Name = 'Arial'
    $shape.TextFrame.TextRange.Font.Size = $size
    $shape.TextFrame.TextRange.Font.Color.RGB = $color
    $shape.TextFrame.TextRange.Font.Bold = $(if ($bold) { -1 } else { 0 })
    $shape.TextFrame.TextRange.ParagraphFormat.Alignment = $align
    return $shape
}

function Add-Text($slide, [string]$text, [float]$x, [float]$y, [float]$w, [float]$h, [float]$size = 18, [int]$color = $dark, [bool]$bold = $false, [int]$align = 1) {
    $sh = $slide.Shapes.AddTextbox(1, $x, $y, $w, $h)
    Set-Text $sh $text $size $color $bold $align | Out-Null
    return $sh
}

function Add-Box($slide, [float]$x, [float]$y, [float]$w, [float]$h, [int]$fill = $gray, [int]$line = $white, [float]$radius = 5) {
    $sh = $slide.Shapes.AddShape(5, $x, $y, $w, $h)
    $sh.Fill.ForeColor.RGB = $fill
    $sh.Line.ForeColor.RGB = $line
    $sh.Line.Weight = 0.8
    return $sh
}

function Add-Image($slide, [string]$path, [float]$x, [float]$y, [float]$w, [float]$h) {
    if ($path -and (Test-Path -LiteralPath $path)) {
        return $slide.Shapes.AddPicture($path, 0, -1, $x, $y, $w, $h)
    }
    return $null
}

function Find-Evidence([string]$pattern) {
    $file = Get-ChildItem -LiteralPath $evidence -Filter $pattern -File -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($file) { return $file.FullName }
    return $null
}

function Find-ProjectImage([string]$pattern) {
    $file = Get-ChildItem -LiteralPath $projectImages -Filter $pattern -File -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($file) { return $file.FullName }
    return $null
}

function Add-Footer($slide, [int]$number) {
    $bar = $slide.Shapes.AddShape(1, 0, 526, 960, 14)
    $bar.Fill.ForeColor.RGB = $red
    $bar.Line.Visible = 0
    $line = $slide.Shapes.AddShape(1, 0, 519, 960, 4)
    $line.Fill.ForeColor.RGB = $yellow
    $line.Line.Visible = 0
    Add-Text $slide 'www.unimeta.edu.co' 420 504 150 13 8 $mid $false 2 | Out-Null
    Add-Text $slide ([string]$number) 905 503 25 13 8 $mid $false 3 | Out-Null
}

function New-ContentSlide([string]$title, [int]$number) {
    $layout = $pres.SlideMaster.CustomLayouts.Item(7)
    $slide = $pres.Slides.AddSlide($pres.Slides.Count + 1, $layout)
    $logoBack = $slide.Shapes.AddShape(1, 25, 12, 155, 43)
    $logoBack.Fill.ForeColor.RGB = $red
    $logoBack.Line.Visible = 0
    Add-Image $slide $logoWhite 36 18 132 31 | Out-Null
    $head = $slide.Shapes.AddShape(1, 205, 11, 720, 52)
    $head.Fill.ForeColor.RGB = $red
    $head.Line.Visible = 0
    Add-Text $slide $title 225 16 680 40 22 $white $true 2 | Out-Null
    Add-Footer $slide $number
    return $slide
}

function Add-CardText($slide, [string]$heading, [string]$body, [float]$x, [float]$y, [float]$w, [float]$h, [int]$accent = $red, [float]$bodySize = 15) {
    Add-Box $slide $x $y $w $h $gray $white | Out-Null
    $stripe = $slide.Shapes.AddShape(1, $x, $y, 7, $h)
    $stripe.Fill.ForeColor.RGB = $accent
    $stripe.Line.Visible = 0
    Add-Text $slide $heading ($x + 18) ($y + 8) ($w - 30) 25 17 $dark $true 1 | Out-Null
    Add-Text $slide $body ($x + 18) ($y + 35) ($w - 30) ($h - 42) $bodySize $dark $false 1 | Out-Null
}

# Portada: se conserva la imagen y composición de la guía institucional.
$cover = $pres.Slides.Item(1)
try { $cover.Shapes.Item(6).Delete() } catch {}
Set-Text $cover.Shapes.Item(2) 'Autor(es): [Nombre del estudiante]  |  Director: [Nombre del director]' 11 $white $false 1 | Out-Null
$cover.Shapes.Item(2).Left = 42; $cover.Shapes.Item(2).Top = 446; $cover.Shapes.Item(2).Width = 760; $cover.Shapes.Item(2).Height = 28
Set-Text $cover.Shapes.Item(3) 'Diciembre 2026' 10 $white $false 3 | Out-Null
$cover.Shapes.Item(3).Left = 814; $cover.Shapes.Item(3).Top = 507; $cover.Shapes.Item(3).Width = 110; $cover.Shapes.Item(3).Height = 18
Set-Text $cover.Shapes.Item(4) 'www.unimeta.edu.co' 8 $white $false 2 | Out-Null
$cover.Shapes.Item(4).Left = 395; $cover.Shapes.Item(4).Top = 507; $cover.Shapes.Item(4).Width = 150; $cover.Shapes.Item(4).Height = 18
Set-Text $cover.Shapes.Item(5) 'Sustentación del proyecto de grado  ·  Ingeniería de Sistemas' 12 $white $true 1 | Out-Null
$cover.Shapes.Item(5).Left = 42; $cover.Shapes.Item(5).Top = 478; $cover.Shapes.Item(5).Width = 720; $cover.Shapes.Item(5).Height = 24
Add-Text $cover 'UNIPARKING' 42 369 720 34 28 $white $true 1 | Out-Null
Add-Text $cover 'Sistema inteligente de gestión de parqueadero con control de acceso ANPR' 42 403 770 38 17 $white $false 1 | Out-Null

# El resto de las diapositivas se reconstruye con la misma paleta institucional.
for ($i = $pres.Slides.Count; $i -ge 2; $i--) { $pres.Slides.Item($i).Delete() }

# 2. Agenda
$s = New-ContentSlide 'CONTENIDO DE LA PRESENTACIÓN' 2
$agenda = @(
    @('01', 'Contexto y problema', 'Necesidad institucional y alcance del proyecto'),
    @('02', 'Solución propuesta', 'Arquitectura, módulos y flujo de operación'),
    @('03', 'Implementación', 'Tecnologías, ANPR y mapa de disponibilidad'),
    @('04', 'Validación', 'Pruebas automatizadas y resultados'),
    @('05', 'Conclusiones', 'Aportes, límites y trabajo futuro')
)
$yy = 95
foreach ($a in $agenda) {
    $box = Add-Box $s 86 $yy 788 60 $gray $white | Out-Null
    Add-Text $s $a[0] 103 ($yy + 9) 55 35 24 $red $true 2 | Out-Null
    Add-Text $s $a[1] 180 ($yy + 8) 260 24 18 $dark $true 1 | Out-Null
    Add-Text $s $a[2] 180 ($yy + 32) 610 20 13 $mid $false 1 | Out-Null
    $yy += 70
}

# 3. Contexto
$s = New-ContentSlide '1. CONTEXTO Y PROBLEMA' 3
Add-CardText $s '¿Qué se busca resolver?' 'UNIMETA requiere una gestión integrada del parqueadero de motocicletas: usuarios, pagos, disponibilidad de espacios, cesión temporal y control de acceso.' 50 95 430 120 $red 16
Add-CardText $s 'Situación actual' 'La información de usuarios, tarifas, pagos y ocupación debe consultarse en módulos separados. Sin una vista centralizada, se dificulta el seguimiento y la toma de decisiones.' 50 235 430 120 $yellow 15
Add-Box $s 535 95 350 260 $gray $white | Out-Null
Add-Text $s 'Datos clave del sistema' 560 112 300 28 18 $dark $true 1 | Out-Null
Add-Text $s '33' 565 158 90 60 42 $red $true 2 | Out-Null
Add-Text $s 'espacios de parqueo' 660 176 180 24 14 $dark $false 1 | Out-Null
Add-Text $s 'Módulos integrados' 565 238 160 24 16 $dark $true 1 | Out-Null
Add-Text $s 'Autenticación  ·  Tarifas y pago  ·  Mapa  ·  Cesión  ·  ANPR  ·  Administración' 565 270 270 50 14 $dark $false 1 | Out-Null
Add-Text $s 'Problema central: información operativa dispersa y ausencia de una gestión unificada del acceso y la disponibilidad.' 50 390 835 48 18 $red $true 2 | Out-Null

# 4. Aporte innovador
$s = New-ContentSlide '2. APORTE INNOVADOR DEL PROYECTO' 4
Add-CardText $s '1. Extracción inteligente' 'A partir de una imagen o cámara, el módulo OCR/IA identifica la placa, muestra la confianza de lectura y permite validarla antes de consultar el pago.' 50 105 270 220 $red 14
Add-CardText $s '2. Asignación + guía' 'El usuario pulsa “Ya llegué”, el sistema consulta la disponibilidad y asigna una plaza. El mapa muestra visualmente su espacio para orientar el ingreso.' 345 105 270 220 $yellow 14
Add-CardText $s '3. Trazabilidad integral' 'Cada evento relaciona usuario, placa, plan, ticket, estado de pago, espacio y acceso. El administrador puede auditar la operación desde un solo panel.' 640 105 270 220 $red 14
Add-Text $s 'No es solo reservar un espacio: es convertir el ingreso al campus en un proceso digital, verificable y guiado.' 65 385 830 48 20 $red $true 2 | Out-Null

# 5. Pregunta y alcance
$s = New-ContentSlide '3. PREGUNTA DE INVESTIGACIÓN Y ALCANCE' 5
Add-Box $s 55 100 850 110 $gray $white | Out-Null
Add-Text $s '¿Cómo mejorar la gestión del parqueadero institucional mediante un sistema web que integre disponibilidad, pagos, cesión temporal y control de acceso automatizado?' 90 126 780 62 22 $dark $true 2 | Out-Null
Add-CardText $s 'Incluye' '• Aplicación web modular\n• Mapa de 33 espacios\n• Flujo de tarifas y pagos simulados\n• Cesi​ón temporal de plazas\n• Simulación ANPR con OCR\n• Panel administrativo' 55 245 395 180 $red 15
Add-CardText $s 'Alcance de validación' 'Se validan los flujos de interfaz, navegación, formularios, estados del mapa y simulación del reconocimiento de placas. El hardware físico y las pasarelas reales quedan para una fase posterior.' 500 245 405 180 $yellow 15

# 6. Objetivos
$s = New-ContentSlide '4. OBJETIVOS' 6
Add-Box $s 50 95 860 105 $gray $white | Out-Null
Add-Text $s 'Objetivo general' 75 110 170 25 17 $red $true 1 | Out-Null
Add-Text $s 'Diseñar e implementar un sistema inteligente de parqueadero para UNIMETA que centralice la gestión de usuarios, tarifas, espacios, cesiones y control de acceso vehicular.' 75 142 800 40 18 $dark $false 1 | Out-Null
$objs = @(
    'Analizar el proceso de operación y sus necesidades.',
    'Diseñar la arquitectura y los módulos funcionales.',
    'Implementar mapa, pagos, cesión y panel administrativo.',
    'Integrar la simulación ANPR para verificar placas.',
    'Validar funcionalidad, usabilidad y navegación.'
)
$x = 50; $n = 1
foreach ($o in $objs) {
    Add-Box $s $x 235 165 145 $gray $white | Out-Null
    Add-Text $s ([string]$n) ($x + 12) 248 35 35 25 $red $true 2 | Out-Null
    Add-Text $s $o ($x + 15) 292 135 70 13 $dark $false 1 | Out-Null
    $x += 175; $n++
}

# 7. Bases tecnológicas
$s = New-ContentSlide '5. BASES TECNOLÓGICAS Y CONCEPTUALES' 7
Add-CardText $s 'Gestión digital' 'Centralizar usuarios, pagos, espacios y accesos permite consultar el estado del parqueadero y mantener trazabilidad de las operaciones.' 50 105 270 220 $red 15
Add-CardText $s 'Arquitectura web' 'Frontend desacoplado en HTML, CSS y JavaScript; persistencia en Supabase/PostgreSQL; módulos independientes conectados por servicios de datos.' 345 105 270 220 $yellow 15
Add-CardText $s 'Calidad de software' 'Pruebas E2E con Selenium WebDriver y Pytest, apoyadas en criterios de adecuación funcional, usabilidad y confiabilidad.' 640 105 270 220 $red 15
Add-Text $s 'Tecnologías principales: JavaScript · HTML5 · CSS3 · Supabase · Tesseract.js · Python · Selenium · Pytest' 75 375 810 40 17 $dark $true 2 | Out-Null

# 8. Ruta metodológica
$s = New-ContentSlide '6. METODOLOGÍA DE DESARROLLO Y VALIDACIÓN' 8
$steps = @(
    @('1', 'Diagnóstico', 'Revisión del proceso y necesidades'),
    @('2', 'Diseño', 'Arquitectura, módulos y flujo de datos'),
    @('3', 'Construcción', 'Prototipo web y persistencia'),
    @('4', 'Pruebas', '80 casos automatizados y evidencias')
)
$x = 55
foreach ($st in $steps) {
    Add-Box $s $x 150 185 150 $gray $white | Out-Null
    Add-Text $s $st[0] $x 164 45 40 30 $red $true 2 | Out-Null
    Add-Text $s $st[1] ($x + 50) 164 120 28 16 $dark $true 1 | Out-Null
    Add-Text $s $st[2] ($x + 18) 220 150 48 14 $mid $false 1 | Out-Null
    if ($x -lt 700) { $ln = $s.Shapes.AddLine($x + 185, 225, $x + 220, 225); $ln.Line.ForeColor.RGB = $red; $ln.Line.Weight = 2 }
    $x += 220
}
Add-Box $s 95 355 770 78 $gray $white | Out-Null
Add-Text $s 'Estrategia de validación' 120 370 230 24 17 $red $true 1 | Out-Null
Add-Text $s 'Pruebas positivas y negativas · validación de campos · navegación intermodular · evidencias fotográficas · reporte consolidado' 360 368 465 45 15 $dark $false 1 | Out-Null

# 9. Arquitectura
$s = New-ContentSlide '7. ARQUITECTURA GENERAL DEL SISTEMA' 9
Add-Box $s 55 115 175 75 $gray $white | Out-Null; Add-Text $s 'Usuarios' 75 132 135 25 18 $dark $true 2 | Out-Null; Add-Text $s 'Estudiantes · docentes · admin' 70 160 145 18 11 $mid $false 2 | Out-Null
Add-Box $s 55 245 175 75 $gray $white | Out-Null; Add-Text $s 'Operación' 75 262 135 25 18 $dark $true 2 | Out-Null; Add-Text $s 'Mapa · ANPR · pagos' 70 290 145 18 11 $mid $false 2 | Out-Null
Add-Box $s 330 150 285 150 $red $red | Out-Null; Add-Text $s 'APLICACIÓN WEB UNIPARKING' 350 170 245 28 18 $white $true 2 | Out-Null; Add-Text $s 'Autenticación · tarifas · mapa\ncesión · ANPR · administración' 360 215 225 55 15 $white $false 2 | Out-Null
Add-Box $s 720 130 170 95 $gray $white | Out-Null; Add-Text $s 'Supabase' 740 148 130 25 18 $dark $true 2 | Out-Null; Add-Text $s 'Auth · BD · API' 745 181 120 18 13 $mid $false 2 | Out-Null
Add-Box $s 720 270 170 95 $gray $white | Out-Null; Add-Text $s 'OCR / ANPR' 740 288 130 25 18 $dark $true 2 | Out-Null; Add-Text $s 'Tesseract.js\nplaca → validación' 740 322 130 32 13 $mid $false 2 | Out-Null
foreach ($p in @(@(230,152,330,205),@(230,282,330,250),@(615,205,720,180),@(615,260,720,318))) { $ln=$s.Shapes.AddLine($p[0],$p[1],$p[2],$p[3]);$ln.Line.ForeColor.RGB=$red;$ln.Line.Weight=2 }

# 10. Flujo
$s = New-ContentSlide '8. FLUJO PRINCIPAL DE OPERACIÓN' 10
$flow = @(
    @('1', 'Registro', 'Usuario crea su cuenta'),
    @('2', 'Tarifa', 'Selecciona plan y jornada'),
    @('3', 'Pago', 'Registra placa y método'),
    @('4', 'Check-in', 'Consulta mapa y espacio'),
    @('5', 'Acceso', 'ANPR verifica vigencia')
)
$x=38
foreach($f in $flow){
    Add-Box $s $x 165 160 145 $gray $white | Out-Null
    Add-Text $s $f[0] ($x+10) 178 38 32 24 $red $true 2 | Out-Null
    Add-Text $s $f[1] ($x+54) 179 95 25 16 $dark $true 1 | Out-Null
    Add-Text $s $f[2] ($x+15) 225 130 48 13 $mid $false 1 | Out-Null
    if($x -lt 750){$ln=$s.Shapes.AddLine($x+160,238,$x+190,238);$ln.Line.ForeColor.RGB=$yellow;$ln.Line.Weight=3}
    $x+=185
}
Add-Text $s 'Resultado esperado: una experiencia de parqueadero trazable, con información disponible para el usuario y el administrador.' 80 370 800 40 20 $red $true 2 | Out-Null

# 11. Interfaces
$s = New-ContentSlide '9. INTERFACES PRINCIPALES DEL PROTOTIPO' 11
$imgHome = Find-ProjectImage '*171138.png'
$imgLogin = Find-ProjectImage '*171222.png'
$imgMap = Find-ProjectImage '*171250.png'
Add-Image $s $imgHome 45 105 270 225 | Out-Null
Add-Image $s $imgLogin 345 105 270 225 | Out-Null
Add-Image $s $imgMap 645 105 270 225 | Out-Null
Add-Text $s 'Inicio del sistema' 45 340 270 25 15 $dark $true 2 | Out-Null
Add-Text $s 'Inicio de sesión' 345 340 270 25 15 $dark $true 2 | Out-Null
Add-Text $s 'Mapa y check-in' 645 340 270 25 15 $dark $true 2 | Out-Null
Add-Text $s 'El usuario inicia sesión, consulta los espacios disponibles y puede solicitar la asignación de una plaza desde el mapa.' 75 395 810 45 17 $dark $false 2 | Out-Null

# 12. Operación administrativa
$s = New-ContentSlide '10. OPERACIÓN ADMINISTRATIVA' 12
$imgDashboard = Find-ProjectImage '*171315.png'
$imgSubs = Find-ProjectImage '*171347.png'
$imgUsers = Find-ProjectImage '*171406.png'
$imgAdminAnpr = Find-ProjectImage '*171426.png'
Add-Image $s $imgDashboard 55 100 390 160 | Out-Null
Add-Image $s $imgSubs 515 100 390 160 | Out-Null
Add-Image $s $imgUsers 55 300 390 160 | Out-Null
Add-Image $s $imgAdminAnpr 515 300 390 160 | Out-Null
Add-Text $s 'Dashboard y métricas' 55 267 390 22 14 $dark $true 2 | Out-Null
Add-Text $s 'Suscripciones y tarifas' 515 267 390 22 14 $dark $true 2 | Out-Null
Add-Text $s 'Usuarios y roles' 55 467 390 22 14 $dark $true 2 | Out-Null
Add-Text $s 'ANPR y mapa en vivo' 515 467 390 22 14 $dark $true 2 | Out-Null

# 13. Pago y ticket
$s = New-ContentSlide '11. FLUJO DE TARIFA, PAGO Y TICKET' 13
$imgPayment = Find-ProjectImage '*171159.png'
$imgTicket = Find-ProjectImage '*171725.png'
Add-Image $s $imgPayment 55 100 480 365 | Out-Null
Add-Image $s $imgTicket 625 100 205 365 | Out-Null
Add-Text $s 'El usuario registra los datos del vehículo, selecciona plan y jornada, y genera un ticket de entrada asociado a la placa.' 75 475 810 28 16 $dark $true 2 | Out-Null

# 14. ANPR
$s = New-ContentSlide '12. CONTROL DE ACCESO CON ANPR' 14
$imgAnprCapture = Find-ProjectImage '*171524.png'
$imgAnprResult = Find-ProjectImage '*171555.png'
Add-Image $s $imgAnprCapture 55 105 380 285 | Out-Null
Add-Image $s $imgAnprResult 475 105 330 300 | Out-Null
Add-CardText $s 'De imagen a validación' 'La captura de la motocicleta se procesa con Tesseract.js. El sistema muestra la placa detectada, la confianza OCR y permite corregirla antes de consultar la base de datos.' 55 420 805 75 $yellow 14

# 15. Pruebas
$s = New-ContentSlide '13. ESTRATEGIA DE PRUEBAS' 15
$metrics = @(@('80','casos automatizados',$red),@('6','módulos cubiertos',$yellow),@('100%','ejecución',$red),@('0','defectos críticos',$green))
$x=55
foreach($m in $metrics){Add-Box $s $x 110 185 120 $gray $white | Out-Null; Add-Text $s $m[0] $x 125 185 48 30 $m[2] $true 2 | Out-Null; Add-Text $s $m[1] ($x+15) 168 155 35 15 $dark $false 2 | Out-Null; $x+=210}
Add-CardText $s 'Qué se verificó' 'Autenticación · navegación · usuarios · tarifas y pago · mapa de 33 espacios · cesión de plazas · ANPR · validaciones HTML5.' 75 280 370 105 $red 15
Add-CardText $s 'Herramientas y referentes' 'Python + Pytest + Selenium WebDriver. Los casos incluyen pruebas positivas, negativas, de navegación y de integridad de interfaz, con captura de evidencia.' 510 280 370 105 $yellow 15

# 16. Resultados
$s = New-ContentSlide '14. RESULTADOS DE LA VALIDACIÓN' 16
Add-Box $s 75 105 350 240 $red $red | Out-Null
Add-Text $s '100%' 100 135 300 70 48 $white $true 2 | Out-Null
Add-Text $s 'de casos aprobados' 105 214 290 32 22 $white $true 2 | Out-Null
Add-Text $s '80 ejecutados · 0 fallidos' 105 267 290 25 16 $white $false 2 | Out-Null
Add-CardText $s 'Evidencia funcional' 'Los flujos principales respondieron correctamente: formularios, navegación entre páginas, cálculo de tarifas, visualización de espacios y carga del módulo ANPR.' 490 105 390 110 $red 15
Add-CardText $s 'Hallazgo para fase productiva' 'La vista administrativa puede abrirse por URL directa en el cliente. Se recomienda implementar guards de enrutamiento y políticas de acceso con JWT/RLS.' 490 235 390 110 $yellow 14
Add-Text $s 'Resultado global: el prototipo es funcionalmente estable dentro del alcance definido.' 80 390 800 32 20 $red $true 2 | Out-Null

# 17. Límites y trabajo futuro
$s = New-ContentSlide '15. LIMITACIONES Y TRABAJO FUTURO' 17
Add-CardText $s 'Estado actual' '• Prototipo web funcional\n• Pagos simulados\n• ANPR mediante cámara o imagen\n• Mapa digital de 33 espacios\n• Pruebas sobre navegador y DOM' 55 110 380 200 $red 15
Add-CardText $s 'Siguiente fase' '• Integrar cámaras IP y talanquera\n• Conectar pasarelas de pago reales\n• Fortalecer control de acceso administrativo\n• Desplegar en infraestructura institucional\n• Medir operación con usuarios reales' 500 110 380 200 $yellow 15
Add-Text $s 'La separación entre prototipo y operación real permite evolucionar el sistema sin perder la arquitectura modular construida.' 90 370 780 45 19 $dark $true 2 | Out-Null

# 18. Conclusiones
$s = New-ContentSlide '16. CONCLUSIONES' 18
$concs = @(
    'Se construyó una plataforma web que centraliza la gestión del parqueadero UNIMETA.',
    'La integración de mapa, pagos, cesión y ANPR cubre los principales flujos de usuario.',
    'La estrategia de pruebas automatizadas alcanzó 80/80 casos aprobados.',
    'El proyecto deja una base técnica clara para integrar hardware y servicios productivos.'
)
$y=105; $n=1
foreach($c in $concs){Add-Box $s 95 $y 770 62 $gray $white | Out-Null; Add-Text $s ([string]$n) 112 ($y+12) 40 35 24 $red $true 2 | Out-Null; Add-Text $s $c 175 ($y+13) 655 35 17 $dark $false 1 | Out-Null; $y+=75;$n++}
Add-Text $s 'Aporte principal: una solución institucional integrada, medible y preparada para crecer.' 75 425 810 30 20 $red $true 2 | Out-Null

# 19. Cierre
$s = New-ContentSlide 'GRACIAS' 19
Add-Text $s 'UNIPARKING' 125 155 710 60 46 $red $true 2 | Out-Null
Add-Text $s 'Sistema inteligente de gestión de parqueadero\ncon control de acceso ANPR' 160 235 640 65 24 $dark $false 2 | Out-Null
Add-Text $s 'Preguntas y comentarios' 240 355 480 35 22 $white $true 2 | Out-Null
$closing = $s.Shapes.AddShape(5, 225, 340, 510, 65); $closing.Fill.ForeColor.RGB = $red; $closing.Line.Visible = 0
Set-Text $closing 'Preguntas y comentarios' 22 $white $true 2 | Out-Null

$pres.Save()
$pres.Close()
$pp.Quit()
Write-Output $out
