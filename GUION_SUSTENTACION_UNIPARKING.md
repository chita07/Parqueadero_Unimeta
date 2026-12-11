# Guion de sustentación — UNIPARKING

**Proyecto:** “UNIPARKING”. Prototipo de sistema web para la optimización de parqueaderos de la Corporación Universitaria del Meta.

**Expositores:** Cristian Arias y Natalia Marín.

**Duración objetivo:** 20 minutos, más preguntas del jurado.

> Distribución propuesta: Cristian presenta las diapositivas 1–5 y 11–14. Natalia presenta las diapositivas 6–10 y 15–19. Si el orden de intervención cambia, basta con intercambiar los nombres sin modificar el contenido técnico.

## Recomendación general de exposición

No lean literalmente todo el texto de las diapositivas. Las diapositivas muestran la idea; el guion explica el problema, la decisión técnica y el aporte. Mantengan un ritmo aproximado de 120–140 palabras por minuto y hagan énfasis en tres ideas:

1. UNIPARKING no es únicamente un registro de vehículos: integra gestión, acceso, disponibilidad, asignación y trazabilidad.
2. El componente diferenciador es la extracción inteligente de placas y su conexión con el pago y el acceso.
3. El usuario no solo consulta si hay espacio: puede recibir una plaza asignada y verla en el mapa como guía de parqueo.

---

## Diapositiva 1 — Portada

**Responsable:** Cristian · **Tiempo:** 40 segundos

### Guion hablado

“Muy buenos días/tardes. Somos Cristian Arias y Natalia Marín, y hoy presentamos nuestro proyecto de grado titulado **UNIPARKING: prototipo de sistema web para la optimización de parqueaderos de la Corporación Universitaria del Meta**.

El proyecto nace de una necesidad concreta: mejorar la forma en que se registran los vehículos, se controla el acceso, se consulta la disponibilidad y se administra la operación del parqueadero institucional.

La propuesta integra una plataforma web con gestión de usuarios, tarifas, tickets, mapa de plazas, cesión temporal y un módulo de reconocimiento automático de placas. Por eso, durante la presentación mostraremos tanto el funcionamiento visible para el usuario como la arquitectura y las decisiones técnicas que soportan el sistema.”

### Énfasis

- Pronunciar desde el comienzo “sistema inteligente”, “extracción de placas” y “asignación de plazas”.
- No presentar el proyecto como una página de reservas; presentarlo como una solución de gestión y control de acceso.

### Transición

“Para ubicar el recorrido de la sustentación, Natalia nos presenta la estructura de la exposición.”

---

## Diapositiva 2 — Contenido de la presentación

**Responsable:** Natalia · **Tiempo:** 35 segundos

### Guion hablado

“La exposición está organizada en cinco momentos. Primero explicaremos el contexto y el problema que motivó el proyecto. Después presentaremos el aporte innovador y la pregunta de investigación. Luego mostraremos los objetivos, la metodología, la arquitectura y el flujo operativo del sistema.

En la segunda parte veremos las interfaces principales, el proceso administrativo, el flujo de tarifa, ticket y acceso, y el componente ANPR. Finalmente presentaremos la estrategia de pruebas, los resultados, las limitaciones y las conclusiones.

La idea es avanzar desde la necesidad institucional hasta la evidencia técnica de que el prototipo funciona dentro del alcance definido.”

### Nota de tiempo

Esta diapositiva debe ser muy breve. No describan todos los puntos con detalle; solo anticipen la historia de la presentación.

### Transición

“Comencemos por el contexto y por el problema que el sistema busca resolver.”

---

## Diapositiva 3 — Contexto y problema

**Responsable:** Cristian · **Tiempo:** 1 minuto 20 segundos

### Guion hablado

“UNIMETA cuenta con un parqueadero de motocicletas que necesita administrar varios procesos relacionados: registro de usuarios, tarifas, pagos, entradas, salidas, ocupación de espacios, cesión temporal y control de acceso.

El problema no es solamente saber si existe un espacio libre. El problema es que toda la operación debe relacionar a la persona, la placa, el plan contratado, el ticket, el estado del pago, el espacio asignado y el momento de entrada o salida.

Cuando estos datos están dispersos, se dificulta responder preguntas básicas de operación: quién ingresó, qué vehículo está dentro, qué plaza está ocupada, qué pago está vigente, cuánto se recaudó y qué espacio debe utilizar un usuario.

En este proyecto trabajamos con un escenario de 33 espacios. La solución integra seis grupos funcionales: autenticación, tarifas y pago, mapa, cesión, ANPR y administración. El problema central se resume así: existe la necesidad de convertir información operativa dispersa en una gestión unificada del acceso y la disponibilidad.”

### Detalle técnico para ampliar si preguntan

- El sistema maneja estados visuales de los espacios: libre, ocupado, “mi espacio”, cedido y reservado.
- El administrador puede consultar usuarios, tarifas, registros de operación, reportes y accesos ANPR.
- La placa funciona como dato de enlace entre los módulos: pago, mapa, ticket, entrada, salida y validación.

### Transición

“A partir de ese problema, el proyecto incorpora elementos que van más allá de un parqueadero básico. Natalia explica cuál es el aporte diferencial.”

---

## Diapositiva 4 — Aporte innovador del proyecto

**Responsable:** Natalia · **Tiempo:** 1 minuto 30 segundos

### Guion hablado

“El aporte del proyecto se concentra en tres capacidades.

La primera es la **extracción inteligente de placas**. El usuario puede cargar una imagen o utilizar la cámara. El sistema procesa la imagen, intenta identificar la placa colombiana, muestra la confianza de lectura y permite corregirla antes de consultar la información del vehículo.

La segunda es la **asignación y guía de parqueo**. El usuario no queda limitado a consultar un mapa general. Después de ingresar su placa y validar su servicio, pulsa ‘Ya llegué’. El sistema revisa la disponibilidad, asigna una plaza y la identifica visualmente en el mapa para orientar el ingreso.

La tercera es la **trazabilidad integral**. El sistema relaciona usuario, placa, plan, ticket, estado del pago, espacio y acceso. Así, el administrador obtiene una visión operativa completa y no únicamente una lista de vehículos.

Por eso, la propuesta no consiste solo en reservar un espacio. Convierte el ingreso al campus en un proceso digital, verificable y guiado.”

### Explicación técnica del componente inteligente

“En términos técnicos, el componente inteligente combina visión/OCR, reglas de validación y consulta de datos. La lectura automática no se acepta ciegamente: se normaliza, se valida contra los formatos de placa y se puede corregir manualmente. Esto es importante porque una lectura OCR puede tener ruido, especialmente en fotografías con poca luz, inclinación o baja resolución.”

### Frase clave ante el jurado

“La innovación no está en usar OCR de manera aislada, sino en conectar la placa detectada con una decisión operativa: permitir la validación del pago, registrar el acceso y continuar hacia la asignación o el mapa.”

### Transición

“Con el aporte definido, pasamos a la pregunta que orientó el desarrollo y al alcance real del prototipo.”

---

## Diapositiva 5 — Pregunta de investigación y alcance

**Responsable:** Cristian · **Tiempo:** 1 minuto 15 segundos

### Guion hablado

“La pregunta de investigación fue: **¿De qué manera la implementación de un prototipo de sistema web puede optimizar la administración de recursos, la generación de reportes y la transparencia en el recaudo del parqueadero de la UNIMETA?**

La palabra prototipo es importante. El alcance del proyecto es diseñar, construir y validar funcionalmente una solución web que demuestre los flujos principales. Incluye la aplicación modular, el mapa de 33 espacios, las tarifas, el flujo de pago simulado, la cesión temporal, el módulo ANPR y el panel administrativo.

La validación se realizó sobre la interfaz, los formularios, la navegación, los estados del mapa, las reglas de operación y la simulación del reconocimiento de placas.

No afirmamos que el sistema ya sea una instalación productiva completa. La integración física con cámaras IP, talanqueras y pasarelas bancarias reales queda fuera de esta fase. La investigación entrega una base funcional y técnica para que esa implementación futura se pueda realizar de forma ordenada.”

### Aclaración importante

Si el jurado pregunta por la palabra “recaudo”, explicar que el prototipo modela tarifas, estados de pago, tickets y cálculo de cobro; las transacciones reales con entidades financieras no se ejecutan en producción.

### Transición

“Para responder esa pregunta se definieron los objetivos que guiaron el diseño y la construcción del prototipo.”

---

## Diapositiva 6 — Objetivos

**Responsable:** Cristian · **Tiempo:** 1 minuto 40 segundos

### Guion hablado

“El objetivo general fue diseñar un prototipo de sistema web para la gestión del parqueadero de la Corporación Universitaria del Meta, digitalizando el registro de vehículos, automatizando la cesión temporal y visualizando en tiempo real la disponibilidad de espacios, dejando bases técnicas para una implementación futura.

Los objetivos específicos se organizaron por capacidades del sistema.

Primero, construir la gestión operativa y administrativa para registrar entradas y salidas, gestionar usuarios, configurar tarifas y generar reportes.

Segundo, proponer la facturación digital, con planes diarios, semanales y mensuales, y una estructura preparada para métodos como PSE, Nequi, Daviplata y tarjeta, aunque en el prototipo el pago es simulado.

Tercero, centralizar usuarios, vehículos, entradas, salidas, pagos y estados de verificación para asegurar integridad y trazabilidad.

Cuarto, elaborar el módulo de reconocimiento de placas asistido por inteligencia artificial y conectado con la base de datos.

Quinto, implementar la confirmación de asistencia y la cesión temporal de plazas.

Y sexto, mostrar el estado de cada espacio en un mapa en tiempo real, diferenciando plazas libres, ocupadas, cedidas y reservadas.”

### Relación con el sistema

- Objetivos 1 y 2: panel administrativo y tarifas.
- Objetivo 3: base local, sincronización y tablas remotas.
- Objetivo 4: módulo ANPR y validación de placa.
- Objetivo 5: módulo de cesión.
- Objetivo 6: mapa, check-in y asignación.

### Transición

“Natalia explicará ahora las bases tecnológicas y conceptuales que permitieron implementar estos objetivos.”

---

## Diapositiva 7 — Bases tecnológicas y conceptuales

**Responsable:** Natalia · **Tiempo:** 1 minuto 10 segundos

### Guion hablado

“El proyecto se apoya en tres bases.

La primera es la gestión digital: centralizar la información permite consultar el estado del parqueadero, reducir registros repetidos y mantener trazabilidad.

La segunda es una arquitectura web desacoplada. El frontend está construido con HTML, CSS y JavaScript, organizado por módulos y páginas. La persistencia utiliza Supabase/PostgreSQL como respaldo remoto, mientras que la operación local utiliza IndexedDB para permitir continuidad cuando la conectividad no está disponible.

La tercera es la calidad de software. Se definió una suite de pruebas end-to-end con Python, Pytest y Selenium WebDriver. Se verificaron flujos positivos, entradas inválidas, navegación, controles de interfaz y estados de los módulos.

En el componente ANPR se utiliza una estrategia híbrida: Groq Vision puede procesar la imagen con un modelo multimodal cuando existe configuración de servidor; si no está disponible, Tesseract.js funciona como respaldo local.”

### Detalle técnico

“El navegador no depende únicamente de una escritura directa en la nube. El módulo `parking-db.js` trabaja con un almacén local llamado `uniparking_local_v2`, que contiene stores para clientes, servicios, estancias, trabajadores, tarifas, cola de sincronización y metadatos. Las operaciones se guardan localmente y se agregan a una `outbox`; cuando hay conexión, el sistema intenta sincronizar mediante `upsert` con Supabase.”

### Transición

“A continuación mostramos cómo se organizó el proceso de desarrollo y la validación.”

---

## Diapositiva 8 — Metodología de desarrollo y validación

**Responsable:** Natalia · **Tiempo:** 1 minuto 10 segundos

### Guion hablado

“La metodología se organizó en cuatro etapas.

La primera fue el diagnóstico, donde se revisaron las necesidades del proceso: usuarios, vehículos, espacios, tarifas, accesos y reportes.

La segunda fue el diseño de la solución: arquitectura, módulos, flujos de datos y reglas de operación.

La tercera fue la construcción del prototipo web, incluyendo las páginas de inicio, pago, mapa, cesión, administración y ANPR, además de la persistencia local y remota.

La cuarta fue la validación mediante 80 casos automatizados y evidencias fotográficas.

La estrategia de pruebas incluyó casos positivos y negativos, validación de campos, navegación entre módulos, visualización de los 33 espacios, carga de imágenes, lectura de placas y consistencia de la interfaz. Cada prueba tenía un resultado esperado y una evidencia, lo que permite relacionar el requisito con el comportamiento observable.”

### Nota para defender la metodología

Si preguntan por qué se usaron pruebas automatizadas, responder: “Porque el sistema tiene múltiples flujos repetitivos y estados de interfaz. Automatizar permite repetirlos con consistencia, reducir la evaluación manual y conservar evidencia comparable.”

### Transición

“Con esa metodología, la siguiente decisión fue definir cómo se relacionan los usuarios, la aplicación, la base de datos y el componente de reconocimiento.”

---

## Diapositiva 9 — Arquitectura general del sistema

**Responsable:** Natalia · **Tiempo:** 1 minuto 35 segundos

### Guion hablado

“La arquitectura tiene cuatro grupos principales.

En el lado izquierdo están los usuarios: estudiantes, docentes, conductores y administradores. Ellos interactúan con la aplicación web según su rol.

En el centro está UNIPARKING, compuesto por autenticación, tarifas, mapa, cesión, ANPR y administración.

En el lado derecho se encuentra Supabase, que soporta autenticación, base de datos y API para la sincronización remota. La aplicación también conserva datos localmente en IndexedDB, lo que permite manejar la operación incluso si temporalmente no hay conexión.

Finalmente está el componente OCR/ANPR. Recibe una imagen, intenta extraer la placa y devuelve un dato que pasa por validación antes de conectarse con la información de pagos y accesos.

La arquitectura es modular: la pantalla no contiene toda la lógica. Las funciones de persistencia y operación están concentradas en `parking-db.js`; el reconocimiento se gestiona en `anpr.js` y en el endpoint `/api/anpr`; y cada módulo utiliza los servicios que necesita.”

### Detalle técnico de persistencia

“Cuando se crea una entrada, el sistema genera un identificador, registra la placa, el cliente, el plan, el espacio, la fecha de entrada y el estado. La escritura local se acompaña de una operación en la cola `outbox`. Cuando la red está disponible, `syncNow()` ordena las operaciones por prioridad y utiliza `upsert` sobre las tablas remotas. Si una escritura falla, permanece pendiente para intentar sincronizarla después.”

### Ventaja técnica

“Esta estructura evita que la interfaz dependa completamente de una conexión instantánea y permite que el sistema evolucione hacia una instalación con varios dispositivos o puntos de acceso.”

### Transición

“Ahora veremos el recorrido completo de una operación, desde el registro del usuario hasta la verificación del acceso.”

---

## Diapositiva 10 — Flujo principal de operación

**Responsable:** Natalia · **Tiempo:** 1 minuto 15 segundos

### Guion hablado

“El flujo principal tiene cinco momentos.

Primero, el usuario se registra o inicia sesión. Segundo, selecciona la tarifa y la jornada, por ejemplo diaria, semanal o mensual, y jornada diurna o nocturna. Tercero, registra la placa y los datos necesarios para generar el ticket de entrada.

Cuarto, consulta el mapa y utiliza el check-in. El sistema verifica si la placa tiene un servicio válido, revisa si ya existe una entrada abierta y busca una plaza disponible.

Quinto, el acceso se puede apoyar en ANPR. La placa detectada se compara con el estado del pago y se registra el evento.

Desde el punto de vista técnico, la placa es el identificador funcional que conecta las etapas. No se trata de cinco procesos aislados: el registro de la placa permite unir el pago, la plaza, la entrada, el acceso y posteriormente la salida.”

### Explicación de asignación

“La función `nextSpace()` obtiene las estancias abiertas, construye un conjunto con los espacios ocupados y recorre las plazas hasta encontrar la primera libre. Además, `withSpaceAssignmentLock()` serializa las asignaciones para reducir el riesgo de que dos solicitudes concurrentes reciban el mismo espacio.”

### Transición

“Veamos ahora cómo este flujo se refleja en las interfaces que utilizarían los usuarios.”

---

## Diapositiva 11 — Interfaces principales del prototipo

**Responsable:** Cristian · **Tiempo:** 1 minuto

### Guion hablado

“En la primera pantalla el usuario encuentra el acceso al sistema y puede consultar las tarifas. La autenticación separa el ingreso de usuarios del acceso administrativo.

En la pantalla de inicio de sesión se validan los campos y se controla el acceso al flujo correspondiente. Una vez dentro, el usuario llega al mapa, donde visualiza la distribución y el estado de las plazas.

El mapa no es una imagen estática. Se construye con elementos que reciben clases de estado: libre, ocupado, cedido, reservado o perteneciente al usuario actual. El contador de disponibilidad se actualiza de acuerdo con las estancias activas.

La función ‘Ya llegué’ permite que el usuario no tenga que buscar manualmente un espacio. Introduce su placa, el sistema valida el servicio y muestra el resultado de la asignación.”

### Frase de defensa

“El valor del mapa está en que convierte una consulta abstracta —‘hay cupos’— en una orientación concreta —‘su plaza asignada es la número X’—.”

### Transición

“La misma información que guía al usuario también se consolida en el panel administrativo.”

---

## Diapositiva 12 — Operación administrativa

**Responsable:** Cristian · **Tiempo:** 1 minuto

### Guion hablado

“El panel administrativo permite observar la operación desde diferentes perspectivas.

El dashboard presenta indicadores como motos registradas, ingresos, suscripciones activas y espacios disponibles. La sección de suscripciones y tarifas permite consultar o configurar los planes definidos por el parqueadero.

La gestión de usuarios permite administrar nombres, cédulas, correos, teléfonos, roles y estados. Esto es importante porque no todos los actores tienen las mismas funciones: un conductor consulta y registra su operación, mientras que un administrador configura y audita.

Finalmente, el panel consolida los registros ANPR y el mapa en vivo. Así se puede revisar qué placas fueron identificadas, si tenían pago, qué nivel de confianza tuvo el OCR y si el evento fue atendido.

La administración no es un módulo aislado. Consume los mismos datos que se generan en el flujo de usuario, lo que permite mantener trazabilidad.”

### Detalle técnico

“Los registros operativos se pueden filtrar por placa, tarifa, fechas y estado. El diseño contempla reportes y exportación, lo que facilita llevar la información del prototipo a una futura operación institucional.”

### Transición

“A continuación mostramos cómo se configura una operación de entrada, desde la tarifa hasta el ticket asociado a la placa.”

---

## Diapositiva 13 — Flujo de tarifa, pago y ticket

**Responsable:** Cristian · **Tiempo:** 1 minuto 10 segundos

### Guion hablado

“En este flujo el usuario selecciona un plan, registra los datos del vehículo, indica el tipo de usuario y selecciona su jornada.

El sistema maneja planes como diario, semanal y mensual. En el prototipo, los valores sirven para demostrar la lógica de operación; la conexión con una pasarela bancaria real queda para una fase posterior.

Cuando se genera la entrada, se crea un ticket con un identificador único. El registro contiene la placa, el nombre, el plan, el estado de la entrada y el espacio asignado. En la versión de operación actual, el cobro puede calcularse al registrar la salida, evitando confundir el ticket de entrada con un pago bancario ya ejecutado.

Esto es importante para la defensa: el sistema sí modela el ciclo de negocio y la trazabilidad del cobro, pero no estamos afirmando que se haya conectado dinero real. El diseño deja preparado el punto donde podría integrarse PSE, Nequi, Daviplata o tarjeta.”

### Detalle técnico

“Para evitar duplicidades, antes de crear una entrada se busca una entrada abierta para la misma placa. Si existe, el sistema impide registrar otra entrada y devuelve el ticket existente. Al cerrar la entrada se calculan las horas de uso, el valor y el ticket de salida.”

### Transición

“El siguiente componente permite que la placa no tenga que ser digitada manualmente en el acceso.”

---

## Diapositiva 14 — Control de acceso con ANPR

**Responsable:** Cristian · **Tiempo:** 1 minuto 50 segundos

### Guion hablado

“Esta es una de las partes más importantes del proyecto. El módulo ANPR permite usar una cámara o cargar la fotografía de una motocicleta.

Primero se muestra la imagen capturada. El sistema intenta localizar la región amarilla de la placa y recortarla. Después genera variantes de procesamiento: contraste, umbralización de Otsu, inversión, enfoque y otras combinaciones. Estas variantes buscan mejorar la lectura en escenarios donde la fotografía tiene ruido, sombras o inclinación.

El sistema utiliza una estrategia de prioridad. Si existe una clave de servidor, el endpoint `/api/anpr` puede consultar un modelo multimodal de Groq Vision, con modelos Qwen configurados para devolver un JSON con la propiedad `placa`. La respuesta se sanitiza y se valida con expresiones regulares para formatos colombianos.

Si el servicio de IA no está disponible o no entrega una respuesta concluyente, el sistema utiliza Tesseract.js local como respaldo. Ejecuta OCR sobre varias variantes y aplica reglas de normalización y consenso para seleccionar una lectura válida.

Finalmente, el resultado se muestra con su confianza, se puede corregir manualmente y se consulta en la base de datos. La placa deja de ser solamente una imagen: se convierte en un dato operativo para verificar pago, registrar acceso y continuar hacia el mapa o el pago.”

### Cómo explicar la imagen con confianza baja

“La confianza no debe interpretarse como una promesa de exactitud absoluta. En la captura se evidencia que el sistema informa la confianza y ofrece corrección manual. Esto es una decisión de seguridad: cuando el reconocimiento no es concluyente, el sistema no oculta la incertidumbre ni permite que una lectura errónea pase directamente a la operación.”

### Pregunta frecuente: ¿por qué llaman IA al módulo?

“Porque el prototipo contempla un motor de visión multimodal para extraer la placa desde la imagen y un respaldo OCR local. En la interfaz también se aplican reglas de validación y corrección. Técnicamente podemos describirlo como reconocimiento automático de placas asistido por visión artificial y OCR, evitando presentarlo como una IA generativa autónoma.”

### Transición

“Una vez construidos estos módulos, necesitábamos demostrar que los flujos eran repetibles y que las funciones principales respondían correctamente.”

---

## Diapositiva 15 — Estrategia de pruebas

**Responsable:** Natalia · **Tiempo:** 1 minuto 20 segundos

### Guion hablado

“La validación se realizó con 80 casos automatizados. Se cubrieron autenticación, navegación, gestión de usuarios, tarifas y pago, mapa de 33 espacios, cesión, ANPR y validaciones HTML5.

La herramienta principal fue Selenium WebDriver, ejecutado desde Pytest y configurado para Chrome en modo headless. Cada caso abre la página correspondiente, interactúa con la interfaz, espera los elementos necesarios, comprueba el resultado esperado y toma una captura de evidencia.

No solo se probaron caminos exitosos. También se probaron campos vacíos, formatos de correo, límites de placa, tipos de teléfono, navegación directa, apertura y cierre de modales, cambio de plan y restricciones de interfaz.

La configuración usa esperas explícitas y condiciones esperadas para reducir falsos negativos por tiempos de renderizado. Además, si un caso falla, el fixture puede generar una captura automática del estado de la pantalla.”

### Detalle técnico de cobertura

- Los casos TC-001 a TC-011 verifican autenticación y modales.
- TC-012 a TC-024 verifican navegación, logo y pie institucional.
- TC-025 a TC-034 cubren usuarios y formularios administrativos.
- TC-035 a TC-046 cubren planes, tarifas y pago.
- TC-047 a TC-069 cubren mapa, check-in, cesión y validaciones.
- TC-070 a TC-076 cubren ANPR y acceso.
- TC-077 a TC-080 cubren usabilidad, resumen de pago y filtros.

### Transición

“Los resultados de esta ejecución se resumen en la siguiente diapositiva.”

---

## Diapositiva 16 — Resultados de la validación

**Responsable:** Natalia · **Tiempo:** 1 minuto 10 segundos

### Guion hablado

“El resultado consolidado fue de 80 casos ejecutados, 80 casos aprobados y cero casos fallidos, equivalente a una tasa de aprobación del 100 por ciento dentro del alcance automatizado.

Esto significa que los flujos evaluados respondieron de acuerdo con los resultados esperados: formularios, navegación, selección de planes, visualización de espacios, carga del módulo ANPR y controles de interfaz.

También se identificó un hallazgo que es importante comunicar con transparencia: la vista administrativa puede abrirse mediante una URL directa en el cliente. No lo ocultamos como si fuera un resultado perfecto. Lo documentamos como una mejora necesaria para una versión productiva.

La recomendación es implementar guards de enrutamiento, autenticación basada en tokens y políticas RLS en Supabase. Por tanto, el 100 por ciento representa la aprobación de los casos diseñados; no significa que el sistema esté listo para producción sin controles adicionales.”

### Si preguntan por el significado del 100 %

“Es una métrica de los casos ejecutados y de los criterios definidos. No es una certificación absoluta de ausencia de errores. El resultado demuestra estabilidad en los flujos cubiertos y permite identificar el trabajo de seguridad que debe continuar.”

### Transición

“Para interpretar correctamente estos resultados, debemos separar lo que ya está implementado en el prototipo de lo que corresponde a una futura puesta en producción.”

---

## Diapositiva 17 — Limitaciones y trabajo futuro

**Responsable:** Natalia · **Tiempo:** 1 minuto 10 segundos

### Guion hablado

“El estado actual corresponde a un prototipo web funcional. Incluye el mapa digital, la gestión de usuarios, las tarifas, el ticket de entrada, la asignación, la simulación ANPR y las pruebas sobre navegador y DOM.

Hay tres límites principales.

El primero es que los pagos son simulados; no se mueve dinero real. El segundo es que las cámaras y el hardware de talanquera todavía no están conectados físicamente. El tercero es que el control de acceso administrativo necesita reforzarse antes de un despliegue productivo.

Como trabajo futuro se propone integrar cámaras IP y talanquera, conectar pasarelas bancarias reales, implementar JWT y RLS, desplegar en infraestructura institucional y medir el comportamiento con usuarios reales.

La arquitectura modular permite que estas mejoras se agreguen sin reconstruir el sistema desde cero. Esa es una de las razones por las que el proyecto se plantea como una base técnica y no solamente como una demostración visual.”

### Detalle de escalabilidad

“La cola de sincronización y el uso de identificadores únicos facilitan trabajar con más de un dispositivo. Para crecer se deben definir conflictos, políticas de concurrencia, auditoría, roles y reglas de consistencia entre dispositivos.”

### Transición

“Con estas precisiones, presentamos las conclusiones principales de la investigación.”

---

## Diapositiva 18 — Conclusiones

**Responsable:** Natalia · **Tiempo:** 1 minuto 15 segundos

### Guion hablado

“Como primera conclusión, se construyó una plataforma web que centraliza la gestión del parqueadero y conecta la información que antes estaría separada entre usuarios, tarifas, accesos, plazas y reportes.

Como segunda conclusión, la integración del mapa, los pagos, la cesión y el ANPR cubre los principales flujos de usuario. El usuario puede pasar de identificarse a consultar una plaza y recibir una guía visual de asignación.

Como tercera conclusión, la automatización de pruebas alcanzó 80 casos aprobados. Esto aporta evidencia objetiva sobre el comportamiento de la interfaz y no depende únicamente de una demostración manual.

Como cuarta conclusión, el proyecto deja una base técnica para integrar hardware, cámaras, pasarelas y operación institucional.

El aporte principal es una solución integrada, medible y preparada para crecer. Lo más importante es que la placa, el pago, el espacio y el acceso se convierten en información relacionada dentro de un mismo proceso.”

### Frase final antes del cierre

“En síntesis, UNIPARKING transforma el parqueadero de un espacio que simplemente recibe vehículos en un servicio digital que identifica, orienta, asigna, verifica y registra.”

---

## Diapositiva 19 — Gracias

**Responsable:** Natalia · **Tiempo:** 20 segundos

### Guion hablado

“Con esto finalizamos la presentación de UNIPARKING. Muchas gracias por su atención. Estamos atentos a las preguntas y comentarios del jurado.”

### Recomendación

No agreguen información nueva en esta diapositiva. Miren al jurado, hagan una pausa y esperen las preguntas.

---

# Guion de demostración opcional — 2 a 3 minutos

Si utilizan un video o una demostración en vivo, expliquen el flujo de esta manera:

1. **Inicio y autenticación — 20 segundos**
   - “Aquí observamos la pantalla de inicio. El usuario puede autenticarse, consultar tarifas o ir al mapa.”
2. **Tarifa y datos — 20 segundos**
   - “Seleccionamos el plan, la jornada y registramos la placa. En esta fase se relaciona el vehículo con el usuario y el servicio.”
3. **Ticket — 20 segundos**
   - “El sistema genera el ticket de entrada y guarda la operación con un identificador único.”
4. **Mapa y asignación — 35 segundos**
   - “Ingresamos la placa en ‘Ya llegué’. El sistema verifica si existe un servicio activo, consulta las estancias abiertas, selecciona una plaza libre y la muestra como espacio del usuario.”
5. **ANPR — 45 segundos**
   - “Cargamos la imagen de la motocicleta. El sistema recorta la región de la placa, procesa variantes, obtiene una lectura, muestra la confianza y permite corregirla antes de validar en la base de datos.”
6. **Panel administrativo — 20 segundos**
   - “Finalmente, el administrador puede observar el registro, el estado del pago, el acceso ANPR y la disponibilidad general.”

## Recomendación para video

Graben el video sin audio, con el cursor visible y pausas cortas entre acciones. Mientras se reproduce, el expositor debe explicar qué entrada recibe el sistema, qué regla aplica y qué resultado produce. Eviten grabar contraseñas, claves API, tokens o datos personales reales.

---

# Preguntas probables del jurado y respuestas preparadas

## 1. ¿Qué diferencia a UNIPARKING de un sistema básico de parqueadero?

“Un sistema básico puede registrar la entrada y la salida. UNIPARKING integra autenticación, tarifas, tickets, disponibilidad de 33 espacios, asignación de plaza, guía visual, cesión temporal, extracción inteligente de placas, validación del pago y panel administrativo. La diferencia está en la integración y en la trazabilidad del proceso completo.”

## 2. ¿Dónde está la inteligencia artificial?

“Está en el componente de reconocimiento de placas asistido por visión artificial. La imagen se analiza para extraer la placa; el resultado se normaliza, se valida contra formatos colombianos y se contrasta con la información del sistema. El prototipo contempla Groq Vision cuando está configurado y Tesseract.js como respaldo local. Además, la confianza y la corrección manual evitan aceptar automáticamente una lectura dudosa.”

## 3. ¿Cómo se asigna una plaza?

“El sistema obtiene las estancias activas, construye el conjunto de espacios ocupados y busca la siguiente plaza disponible. La asignación se realiza con una cola o bloqueo lógico para evitar duplicidades cuando llegan solicitudes concurrentes. La plaza queda asociada a la entrada y el mapa la muestra como el espacio del usuario.”

## 4. ¿Qué ocurre si no hay internet?

“La operación local utiliza IndexedDB. Los registros se guardan en stores locales y las operaciones pendientes se colocan en una outbox. Cuando vuelve la conexión, el sistema intenta sincronizar con Supabase mediante operaciones upsert. La estrategia debe complementarse en producción con políticas de conflicto y auditoría.”

## 5. ¿Por qué no integraron una talanquera real?

“El alcance fue el diseño, construcción y validación del prototipo web. La integración física requiere hardware, cámaras IP, controladores, pruebas eléctricas, red institucional y protocolos de seguridad. Se dejó definido el punto de integración: la placa validada y el estado del acceso pueden ser consumidos por un controlador físico en una siguiente fase.”

## 6. ¿El pago es real?

“No. El prototipo simula los métodos y registra la lógica del servicio, la tarifa, el ticket y el estado del cobro. No se procesan transacciones financieras reales. Para producción se deben integrar las APIs oficiales, manejar webhooks, conciliación, seguridad y protección de datos.”

## 7. ¿Qué significa que aprobaron el 100 % de las pruebas?

“Significa que los 80 casos diseñados y ejecutados cumplieron su resultado esperado. Es una evidencia de cobertura funcional sobre el alcance definido, no una afirmación de que no exista ningún riesgo. De hecho, se documentó como mejora pendiente el control de acceso a la vista administrativa por URL directa.”

## 8. ¿Cómo validaron la placa si el OCR se equivoca?

“El sistema utiliza varias medidas: recorte de la región amarilla, preprocesamiento, varias pasadas de OCR, normalización, expresiones regulares para formatos colombianos, confianza de lectura y corrección manual. La placa corregida es la que se utiliza para validar en la base de datos.”

## 9. ¿Cómo protegerían los datos en producción?

“Se deben aplicar autenticación robusta, autorización por rol, JWT, políticas RLS en Supabase, validación en backend, protección de claves, HTTPS, auditoría de accesos y minimización de datos personales. También se debe evitar que la clave pública o la URL sean consideradas mecanismos suficientes de seguridad.”

## 10. ¿El sistema escala a más espacios?

“Sí, la lógica de asignación trabaja con el conjunto de espacios y registros activos, no con una sola plaza fija. Para escalar se debe parametrizar la distribución, definir zonas y mejorar la concurrencia y la sincronización. El mapa y el modelo de datos deben mantenerse consistentes cuando existan varios dispositivos operando al mismo tiempo.”

---

# Frases que conviene evitar

- Evitar decir: “El sistema está listo para producción”.
  - Decir: “El prototipo es funcional y deja una base técnica para una implementación productiva.”
- Evitar decir: “La IA siempre reconoce correctamente la placa”.
  - Decir: “El sistema automatiza la extracción, muestra confianza y permite corrección cuando la lectura no es concluyente.”
- Evitar decir: “El 100 % prueba que no hay errores”.
  - Decir: “El 100 % corresponde a los 80 casos definidos y ejecutados dentro del alcance de la validación.”
- Evitar decir: “El pago ya está conectado a bancos”.
  - Decir: “El prototipo modela el flujo de tarifas, tickets y estados de pago; la pasarela real queda como trabajo futuro.”

# Cierre recomendado

La idea que debe quedar en el jurado es:

> **UNIPARKING integra identificación, pago, asignación, orientación y control de acceso en un mismo proceso digital, con evidencia funcional y una arquitectura preparada para crecer.**
