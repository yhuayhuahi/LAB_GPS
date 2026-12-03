// ==============================================================================
// CUERPO DEL INFORME DE LABORATORIO (content.typ)
// Práctica 08: Plan de Gestión de la Calidad — Proyecto Editorial QSY
// ==============================================================================

#import "palette.typ": *
#import "components.typ": *

#show figure.where(kind: table): set block(breakable: true)
#show heading: set block(sticky: true)

= SOLUCIÓN Y RESULTADOS

== EJERCICIOS/PROBLEMAS RESUELTOS

El presente informe documenta la elaboración y aplicación del Plan de Gestión de la Calidad al sistema de software desarrollado durante el curso para Editorial QSY. Todas las evaluaciones, métricas y defectos consignados corresponden al estado real del repositorio y a ejecuciones verificables sobre el backend, el frontend web y la compilación móvil para Android.

=== Descripción general del proyecto y estado actual de desarrollo

El sistema de Gestión Comercial y Control de Existencias para Editorial QSY resuelve la operación en consignación de textos de enseñanza del idioma quechua distribuidos mediante tres sedes aliadas en la ciudad de Arequipa: Trilce, Siglo XX y Jerusalén. La arquitectura sigue un modelo monolítico modular compuesto por un servidor API REST en Node.js con Express, TypeScript, validación de esquemas con Zod y persistencia relacional en SQLite embebido compatible con PostgreSQL, junto a un cliente web responsivo en React, Vite y Tailwind CSS empaquetado como aplicación móvil nativa con Capacitor 8 para Android. El sistema implementa tres perfiles con control de acceso basado en roles: Administrador General, Logística y Distribuidor de sede.

El proyecto se organiza bajo un enfoque iterativo con 19 historias de usuario distribuidas en cinco sprints del producto mínimo viable y una historia posterior de fase dos. Al momento de esta evaluación se encuentran implementadas y cubiertas por pruebas 16 historias de usuario correspondientes a los Sprints 1 al 4, que abarcan autenticación y aislamiento por sede, gestión de sucursales, catálogo con tarifas inmutables, despachos en consignación, inventario multisede, mermas justificadas, alertas de stock crítico, ventas móviles con operación offline, comprobantes PDF, solicitudes de reabastecimiento, liquidaciones automáticas con comisión fija y control de cobros. Las historias HU-17 y HU-18 del Sprint 5, así como HU-19 de fase posterior, permanecen en estado de backlog y no forman parte de la ejecución actual.

=== Objetivos y criterios de calidad seleccionados

Tomando como marco de referencia el modelo ISO/IEC 25010 y las condiciones operativas reales de Editorial QSY, se seleccionaron siete criterios de calidad prioritarios. La selección responde a los riesgos propios de la venta en consignación con comisión fija, la necesidad de operar en locales con señal móvil intermitente y la separación estricta de datos entre distribuidoras. En la Tabla 1 se detalla cada criterio, el aspecto técnico evaluado y su justificación para el proyecto.

#figure(
  latte-table(
    columns: (1.2fr, 2fr, 2fr),
    headers: ("Criterio de calidad", "Aspecto del sistema evaluado", "Importancia para el proyecto"),
    rows: (
      ("Adecuación funcional", "Exactitud en cálculos de stock, comisiones fijas, liquidaciones, cobros y bloqueo de sobreventa.", "Un error aritmético o una doble liquidación produce pérdidas económicas directas para la editorial y conflictos con las distribuidoras."),
      ("Seguridad", "Autenticación JWT con hash bcrypt, autorización RBAC y aislamiento estricto por sucursal.", "Impide que una distribuidora consulte ventas o inventario de otra sede, o que modifique precios oficiales del catálogo."),
      ("Confiabilidad", "Integridad transaccional en entregas, idempotencia en ventas y cola local de sincronización offline.", "Los locales ubicados en el centro histórico presentan cortes de señal; el sistema debe evitar ventas duplicadas o pérdida de registros."),
      ("Rendimiento y eficiencia", "Tiempo de respuesta de la API local, compilación del paquete web y ligereza del instalador móvil.", "La atención en mostrador exige registrar ventas en segundos desde teléfonos de gama de entrada con conectividad limitada."),
      ("Usabilidad", "Legibilidad tipográfica, navegación móvil flotante, mensajes claros y ausencia de jerga técnica interna.", "Los vendedores operan el sistema desde pantallas pequeñas; una interfaz confusa o truncada retrasa el cobro y genera errores humanos."),
      ("Compatibilidad", "Funcionamiento consistente en navegadores web modernos y empaquetado nativo en Android mediante Capacitor.", "Permite que administración y logística trabajen desde escritorio mientras los vendedores atienden desde teléfonos Android."),
      ("Mantenibilidad", "Tipado estático estricto en TypeScript, análisis estático con oxlint y separación modular por capas.", "Facilita incorporar el Sprint 5 sin introducir regresiones en los cuatro sprints ya estabilizados."),
    ),
  ),
  caption: [Criterios de calidad seleccionados para el sistema de Editorial QSY según ISO/IEC 25010.],
) <tab:criterios>

=== Plan de Gestión de la Calidad

El Plan de Gestión de la Calidad articula actividades preventivas de aseguramiento y actividades detectivas de control adaptadas a la etapa actual del proyecto, donde los módulos centrales de operación comercial están implementados y en proceso de estabilización previa al Sprint 5.

*Objetivos de calidad del proyecto:* asegurar el cumplimiento íntegro de las reglas de negocio críticas mediante pruebas automatizadas repetibles; mantener cero errores de compilación y cero fallos de seguridad en el control de acceso por sede; garantizar la operatividad visual y funcional de la aplicación tanto en web responsiva como en APK Android; y gestionar de forma trazable cada defecto detectado hasta su verificación.

*Actividades de aseguramiento de calidad QA:* se aplican de forma preventiva durante el desarrollo e incluyen la validación estricta de contratos de entrada mediante esquemas Zod en cada controlador del backend, la verificación de tipos con TypeScript en ambos subproyectos, el análisis estático del código frontend con oxlint, la revisión de historias de usuario y reglas de negocio antes de cada sprint, y el mantenimiento de una arquitectura separada en rutas, controladores, servicios y repositorios.

*Actividades de control de calidad QC:* se ejecutan sobre el producto implementado mediante la batería de pruebas de integración y funcionales del backend, pruebas de regresión tras cada corrección, inspección manual de interfaces en resoluciones móviles y de escritorio, compilación de producción con Vite y pruebas de empaquetado e instalación del APK en un dispositivo Android físico.

*Responsables y herramientas:* la distribución de responsabilidades respeta los roles definidos por el equipo en la gestión ágil del proyecto, tal como se consolida en la Tabla 2.

#figure(
  latte-table(
    columns: (1.5fr, 1.4fr, 2.1fr),
    headers: ("Responsable", "Rol en calidad", "Actividades y herramientas asignadas"),
    rows: (
      ("Mollo Chuquicaña Dolly Yadhira", "Líder de QA y Pruebas", "Diseño y ejecución de suites de integración en Node Test Runner con tsx, verificación de reglas de negocio y registro de defectos."),
      ("Arce Mayhua Leonardo Ruben", "Calidad Backend y Seguridad", "Validación con Zod, control RBAC, pruebas transaccionales en SQLite, compilación con tsc y corrección de defectos de API."),
      ("Alvarez Choque Miguel Angel", "Calidad Frontend y UI Móvil", "Análisis estático con oxlint, compilación con Vite, inspección responsiva en navegador y verificación de APK Android vía ADB."),
      ("Huayhua Hillpa Yourdyy Yossimar", "Arquitectura, BD y Scrum Master", "Integridad referencial del esquema DDL, trazabilidad del backlog, gestión de versiones en Git y seguimiento de mejoras."),
    ),
  ),
  caption: [Matriz de responsables y herramientas del Plan de Gestión de la Calidad.],
) <tab:responsables>

*Métricas e indicadores de evaluación:* el seguimiento cuantitativo emplea seis indicadores medibles directamente sobre el repositorio: porcentaje de pruebas automatizadas aprobadas, cobertura de requisitos del backlog evaluados, tasa de defectos corregidos, cantidad de errores y advertencias de análisis estático, tiempo de ejecución de pruebas y tiempos de compilación del producto.

*Criterios de aprobación y fallo de pruebas:* una prueba automatizada se considera aprobada cuando la respuesta HTTP, el estado persistido en base de datos y las reglas de negocio coinciden exactamente con el resultado esperado sin excepciones no controladas. Una compilación o verificación estática aprueba si finaliza con código de salida cero y cero errores de tipado o sintaxis. Cualquier discrepancia en permisos, cálculos monetarios, consistencia de inventario o visualización móvil bloqueante se clasifica como prueba fallida y origina un registro de defecto.

=== Tipos de pruebas seleccionadas y su justificación

De acuerdo con la arquitectura monolítica y el avance real al cierre del Sprint 4, se seleccionaron seis tipos de evaluación pertinentes y ejecutables sobre los módulos disponibles. La Tabla 3 resume cada tipo seleccionado, su alcance dentro del proyecto y la justificación técnica de su inclusión.

#figure(
  latte-table(
    columns: (1.3fr, 1.9fr, 2fr),
    headers: ("Tipo de prueba", "Alcance en Editorial QSY", "Justificación de selección"),
    rows: (
      ("Pruebas de integración de API", "Ejecución de 86 casos sobre rutas, controladores, servicios y SQLite real.", "Valida de extremo a extremo la persistencia, transacciones atómicas y reglas de negocio del núcleo comercial."),
      ("Pruebas funcionales de caja negra", "Verificación de entradas válidas, vacías, negativas, decimales y duplicadas.", "Asegura que los formularios y endpoints rechacen datos corruptos antes de alterar inventario o saldos."),
      ("Pruebas de seguridad y RBAC", "Validación de JWT, hash bcrypt y bloqueo de acceso cruzado entre sedes.", "El aislamiento por sucursal y la inmutabilidad de precios son requisitos críticos del modelo de consignación."),
      ("Pruebas unitarias de utilidades", "Cálculo monetario en céntimos, zonas horarias de Lima y cómputo de liquidaciones.", "Elimina errores de redondeo de punto flotante y desfases de fecha en el cierre financiero."),
      ("Análisis estático y compilación", "Ejecución de tsc en backend y frontend, oxlint y compilación de producción Vite.", "Detecta errores de tipos, dependencias faltantes y malas prácticas de React sin ejecutar manualmente cada vista."),
      ("Compatibilidad móvil y usabilidad", "Empaquetado Capacitor 8, instalación por ADB en Samsung SM-A045M e inspección visual.", "El sistema se usa desde celulares en mostrador; es indispensable verificar menús, tablas y notificaciones en pantalla real."),
    ),
  ),
  caption: [Tipos de pruebas seleccionadas y justificación técnica para el estado actual del proyecto.],
) <tab:tipos-pruebas>

*Plan de pruebas diferidas por estado del proyecto:* conforme a las consideraciones de la guía, las pruebas que no pueden ejecutarse aún por la etapa actual del sistema se planifican explícitamente para la fase de cierre del Sprint 5 y preproducción en servidor. La Tabla 4 detalla cada prueba pendiente, la justificación de su postergación, el procedimiento previsto y su criterio objetivo de aceptación.

#figure(
  {
    set text(size: 8.2pt)
    latte-table(
      columns: (1.1fr, 1.45fr, 1.65fr, 1.2fr),
      headers: ("Prueba diferida", "Justificación actual", "Procedimiento y entorno planificado", "Criterio de aceptación"),
      rows: (
        ("Carga y estrés (k6)", "El servidor opera aún en entorno local SQLite y no en VPS con PostgreSQL.", "Desplegar backend en entorno staging con PostgreSQL y simular con k6 hasta 50 usuarios concurrentes registrando ventas y consultas.", "Tiempo p95 menor a 300 ms y tasa de error HTTP menor al 1 %."),
        ("Seguridad dinámica (OWASP ZAP)", "No existe aún instancia staging expuesta con HTTPS y encabezados de producción.", "Ejecutar escaneo pasivo y activo automatizado con OWASP ZAP sobre la API autenticada en staging antes de la salida a producción.", "Cero vulnerabilidades críticas o altas sin mitigar."),
        ("Pruebas E2E de interfaz (Playwright)", "El flujo móvil offline se verificó manualmente en navegador y teléfono físico.", "Automatizar flujos críticos en Playwright simulando modo sin red, encolado local y resincronización al reconectar.", "100 % de escenarios críticos aprobados en escritorio y vista móvil."),
        ("Análisis estático del backend", "El manifiesto del servidor aún no tiene linter configurado (DEF-07).", "Configurar oxlint o ESLint para TypeScript en backend e incorporar su ejecución en el flujo previo a cada commit.", "0 errores de linting en todos los módulos del servidor."),
        ("Integración de Sprint 5 (HU-17 y HU-18)", "El dashboard gerencial y la búsqueda por DNI siguen en estado de backlog.", "Incorporar casos automatizados en Node Test Runner al implementar HU-17 y HU-18, validando filtros, ranking y permisos RBAC.", "100 % de pruebas aprobadas y cobertura del 100 % del MVP."),
      ),
    )
  },
  caption: [Plan de ejecución posterior para las pruebas diferidas según la etapa actual del proyecto.],
) <tab:plan-diferidas>

=== Fichas de los casos de prueba diseñados

La batería automatizada comprende 86 casos de prueba en el backend, complementados por verificaciones de compilación, análisis estático e inspección móvil. Para representar de manera trazable todos los módulos críticos sin caer en redundancias, la Tabla 5 presenta 10 fichas representativas que cubren seguridad, inventario, ventas offline, reabastecimiento, liquidaciones, cobros, análisis estático y empaquetado Android.

#figure(
  {
    set text(size: 8pt)
    latte-table(
      columns: (0.65fr, 1.25fr, 1.05fr, 1.55fr, 1.2fr, 1.15fr, 0.75fr),
      headers: ("Código", "Nombre y objetivo", "Módulo", "Procedimiento y entradas", "Resultado esperado", "Resultado obtenido", "Estado"),
      rows: (
        ("CP-01", "Bloqueo de acceso cruzado entre sedes", "Auth y RBAC", "Iniciar sesión como Distribuidor Sede A y solicitar datos de Sede B vía API.", "HTTP 403 Forbidden y rechazo de acceso cruzado.", "HTTP 403 recibido en 4.99 ms.", "Aprobada"),
        ("CP-02", "Inmutabilidad de precios por distribuidor", "Catálogo", "Enviar petición de creación y cambio de tarifa autenticado como Distribuidor.", "HTTP 403 Forbidden en ambas operaciones.", "HTTP 403 en 4.58 ms y 4.28 ms.", "Aprobada"),
        ("CP-03", "Bloqueo de despacho sin stock central", "Consignación", "Solicitar despacho con cantidad mayor al stock disponible en Almacén Central.", "HTTP 400 Bad Request sin alterar el inventario.", "HTTP 400 validado en 16.20 ms.", "Aprobada"),
        ("CP-04", "Justificación obligatoria de merma", "Inventario", "Registrar salida no comercial con justificación vacía o menor a 5 caracteres.", "HTTP 400 Bad Request y bloqueo del movimiento.", "HTTP 400 validado en 6.68 ms.", "Aprobada"),
        ("CP-05", "Venta móvil, idempotencia y sobreventa", "Ventas", "Registrar venta con UUID repetido y luego intentar vender más que el stock.", "Sin duplicar venta; rechazo de sobreventa.", "Validado íntegramente en 45.73 ms.", "Aprobada"),
        ("CP-06", "Rollback atómico en reposición", "Reposición", "Intentar entregar una solicitud superando el stock del almacén central.", "Rechazo total sin efectos parciales en BD.", "Rollback verificado en 18.14 ms.", "Aprobada"),
        ("CP-07", "Liquidación exacta sin doble conteo", "Liquidación", "Generar dos liquidaciones simultáneas sobre ventas del mismo período.", "Cálculo exacto en céntimos y una sola liquidación.", "Concurrencia controlada en 20.64 ms.", "Aprobada"),
        ("CP-08", "Cobro parcial y cierre en centavos", "Cobranzas", "Registrar 3 pagos de S/ 8.33 más S/ 0.01 sobre deuda de S/ 25.00.", "Estado PAGADA con saldo 0.00 y bloqueo posterior.", "Saldado exacto en 30.57 ms.", "Aprobada"),
        ("CP-09", "Análisis estático y build frontend", "Frontend Web", "Ejecutar oxlint sobre frontend y compilar bundle de producción con tsc y Vite.", "Código de salida 0 y cero errores de compilación.", "0 errores en oxlint y build en 1.19 s.", "Aprobada"),
        ("CP-10", "Empaquetado e instalación Android", "App Android", "Sincronizar Capacitor 8, compilar assembleDebug con JDK 21 e instalar vía ADB.", "APK generada e instalación exitosa en SM-A045M.", "APK de 4.1 MB instalada con estado Success.", "Aprobada"),
      ),
    )
  },
  caption: [Fichas de los casos de prueba representativos diseñados y ejecutados sobre Editorial QSY.],
) <tab:fichas-cp>

=== Evidencias de las pruebas ejecutadas

Con el propósito de respaldar empíricamente las fichas de la Tabla 5, se ejecutaron las herramientas de prueba, análisis estático y compilación directamente sobre el estado actual del repositorio. En primer lugar, la ejecución completa de la suite automatizada del backend mediante `npm test` recorrió los cinco archivos de integración correspondientes a los Sprints 1 al 5. Como se muestra en la Tabla 6, las 86 pruebas distribuidas en 17 suites finalizaron sin fallos.

#figure(
  latte-table(
    columns: (2.25fr, 1.75fr, 0.6fr, 0.8fr, 0.9fr),
    headers: ("Archivo de prueba", "Cobertura funcional", "Suites", "Aprobadas", "Duración"),
    rows: (
      ("integration.test.ts", "HU-01, HU-02, RN-05 y HU-03", "4", "23 / 23", "1 180.25 ms"),
      ("sprint2.integration.test.ts", "HU-04, HU-05, HU-06, HU-07 y HU-08", "5", "16 / 16", "1 456.63 ms"),
      ("sprint3.integration.test.ts", "HU-09, HU-10, HU-11 y HU-12", "1", "2 / 2", "445.99 ms"),
      ("sprint4.integration.test.ts", "HU-13 y HU-14", "2", "18 / 18", "1 672.02 ms"),
      ("sprint5.integration.test.ts", "Utilidades monetarias, HU-15 y HU-16", "3", "27 / 27", "1 407.19 ms"),
      ("Resumen total de ejecución", "16 historias de usuario verificadas", "17", "86 / 86", "12 637.62 ms"),
    ),
  ),
  caption: [Desglose real de la ejecución de la suite de pruebas automatizadas del backend.],
) <tab:evidencia-tests>

La Figura 1 muestra la captura directa de la terminal Kitty al concluir la suite de integración del backend con 86 pruebas aprobadas y cero fallos en 7 504.72 ms. Por su parte, la Figura 2 evidencia la ejecución de `oxlint` sobre los 27 archivos del frontend, reportando cero errores y 15 advertencias en 134 ms.

#figure(
  box(
    stroke: 0.7pt + latte.surface1,
    radius: 5pt,
    clip: true,
    image("img/kitty_shot_2.png", width: 96%),
  ),
  caption: [Captura en terminal Kitty de la ejecución completa de la suite de integración del backend con 86 pruebas aprobadas.],
) <fig:kitty-backend>

#figure(
  box(
    stroke: 0.7pt + latte.surface1,
    radius: 5pt,
    clip: true,
    image("img/kitty_shot_1.png", width: 96%),
  ),
  caption: [Captura en terminal Kitty del análisis estático con oxlint en frontend con 0 errores y 15 advertencias.],
) <fig:kitty-frontend>

Para evidenciar la compatibilidad móvil y la verificación visual en un entorno físico real, la aplicación empaquetada con Capacitor 8 se instaló en un dispositivo Samsung Galaxy A04 conectado al backend local mediante túnel USB con `adb reverse`. La Figura 3 recoge tres vistas capturadas directamente del teléfono: la pantalla de venta rápida con estado conectado en línea, el menú de navegación flotante que corrige el desplazamiento del contenido y la vista de inventario exclusivo por sede con bordes reforzados.

#figure(
  grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 8pt,
    box(stroke: 0.7pt + latte.surface1, radius: 5pt, clip: true, image("img/app_mobile_sales.png", width: 100%)),
    box(stroke: 0.7pt + latte.surface1, radius: 5pt, clip: true, image("img/app_mobile_menu.png", width: 100%)),
    box(stroke: 0.7pt + latte.surface1, radius: 5pt, clip: true, image("img/app_mobile_inventory.png", width: 100%)),
  ),
  caption: [Capturas reales de QSY Ventas en Samsung SM-A045M conectado al servidor local: venta rápida, menú flotante e inventario de sede.],
) <fig:app-mobile>

La evidencia recopilada demuestra que la lógica del servidor y el empaquetado cliente-móvil operan con estabilidad. En cuanto a los tiempos de respuesta medidos durante las pruebas de integración sobre SQLite embebido, las operaciones con cifrado criptográfico bcrypt oscilaron entre 202.88 ms y 363.22 ms, mientras que las operaciones regulares de consulta y escritura respondieron en un rango de 4.05 ms a 32.94 ms. Por su parte, la inspección estática con oxlint detectó 15 advertencias en el código React del frontend que, aunque no impiden la compilación, constituyen oportunidades concretas de mejora documentadas en el registro de defectos.

=== Registro y clasificación de defectos

Durante las sesiones de verificación funcional en navegador, pruebas en teléfono físico y ejecución del analizador estático se identificaron siete defectos reales. Cinco defectos funcionales y visuales del frontend fueron corregidos y verificados en el commit `d9a708e`, mientras que dos hallazgos técnicos de análisis estático permanecen abiertos en seguimiento para el Sprint 5. La Tabla 7 consolida el registro completo con los siete campos requeridos por la guía.

#figure(
  {
    set text(size: 8pt)
    latte-table(
      columns: (0.65fr, 1.45fr, 0.95fr, 1.3fr, 0.75fr, 0.75fr, 1.45fr),
      headers: ("Código", "Descripción del problema", "Módulo", "Pasos para reproducir", "Severidad", "Estado", "Acción correctiva propuesta"),
      rows: (
        ("DEF-01", "Botones de ticket PDF y WhatsApp activos en ventas offline y cálculo de vuelto en S/ 0.00 con efectivo insuficiente.", "Ventas (SalesView)", "Desconectar red, registrar venta y probar pago menor al total.", "Alta", "Cerrado", "Ocultar PDF y WhatsApp en modo offline y mostrar alerta de monto faltante."),
        ("DEF-02", "Menú móvil no colapsaba a hamburguesa y luego desplazaba el contenido inferior al abrirse.", "Barra de navegación", "Abrir la aplicación en pantalla menor a 1024 px y pulsar el botón de menú.", "Media", "Cerrado", "Implementar menú desplegable flotante con overlay de cierre externo."),
        ("DEF-03", "El panel de notificaciones se recortaba por el borde izquierdo en teléfonos de 360 px.", "Campana de alertas", "Abrir la campana de notificaciones desde un dispositivo móvil angosto.", "Media", "Cerrado", "Aplicar posición fija con márgenes laterales en móvil y relativa en escritorio."),
        ("DEF-04", "Fechas UTC de SQLite sin conversión a hora de Lima y errores mostrados con alert bloqueante.", "Inventario, Despachos y Ventas", "Registrar movimiento o provocar validación fallida en un modal.", "Media", "Cerrado", "Convertir fechas a hora local de Lima y mostrar banners de error en línea."),
        ("DEF-05", "Fuente sin Roboto, clase text-2xs sin declarar, textos internos HU/RN visibles y badge de sede muy redondeado.", "Estilos y Vistas", "Navegar por tablas de inventario, liquidaciones y login en móvil.", "Baja", "Cerrado", "Cargar Roboto, declarar text-2xs, reforzar bordes, limpiar textos internos y usar bordes cuadrados."),
        ("DEF-06", "15 advertencias de oxlint por setState síncrono en useEffect y dependencias incompletas.", "Frontend React", "Ejecutar npm run lint dentro de la carpeta frontend.", "Media", "Abierto", "Refactorizar cargas iniciales en efectos y completar arreglos de dependencias."),
        ("DEF-07", "Ausencia de linter estático configurado en el servidor backend.", "Backend Config", "Ejecutar npm run lint dentro de la carpeta backend.", "Baja", "Abierto", "Integrar oxlint o ESLint para TypeScript en el backend y añadirlo al flujo de verificación."),
      ),
    )
  },
  caption: [Registro y clasificación de defectos identificados durante las pruebas de Editorial QSY.],
) <tab:defectos>

*Análisis de riesgo de defectos:* el hallazgo de mayor impacto fue DEF-01, clasificado con severidad Alta porque inducía al vendedor a entregar mercadería sin advertir un cobro incompleto o a intentar descargar comprobantes inexistentes sin conexión; su corrección eliminó el riesgo operativo en mostrador. Entre los defectos aún abiertos, DEF-06 representa el mayor riesgo técnico porque invocar actualizaciones de estado de forma síncrona dentro de efectos de React puede generar renderizados en cascada y desactivar optimizaciones del compilador, afectando la fluidez en celulares de gama baja. Por el contrario, DEF-07 es de severidad Baja, pero resolverlo evitará la acumulación de deuda técnica durante el Sprint 5.

=== Métricas, resultados y análisis de calidad

A partir de las evidencias recopiladas sobre el proyecto, se calcularon los indicadores de calidad definidos en el plan. La Tabla 8 presenta las fórmulas aplicadas, los valores reales obtenidos y el nivel de cumplimiento frente a los umbrales propuestos.

#figure(
  latte-table(
    columns: (1.7fr, 1.9fr, 1.1fr, 1.5fr),
    headers: ("Métrica de calidad", "Fórmula aplicada", "Valor obtenido", "Interpretación técnica"),
    rows: (
      ("Porcentaje de pruebas aprobadas", "(86 aprobadas / 86 ejecutadas) × 100", "100.0 %", "Estabilidad total en la lógica del backend sin regresiones."),
      ("Cobertura de requisitos del backlog", "(16 HU evaluadas / 19 HU totales) × 100", "84.21 %", "Cubre el 100 % de los Sprints 1 a 4; restan HU-17, HU-18 y HU-19."),
      ("Cobertura del alcance MVP", "(16 HU evaluadas / 18 HU MVP) × 100", "88.89 %", "Alto avance funcional previo al cierre del Sprint 5."),
      ("Cantidad de defectos identificados", "Conteo total registrado en QA", "7 defectos", "1 Alta, 4 Media y 2 Baja detectados en pruebas reales."),
      ("Tasa de defectos corregidos", "(5 cerrados / 7 identificados) × 100", "71.43 %", "El 100 % de defectos de severidad Alta está corregido."),
      ("Errores de ejecución y compilación", "Errores en tsc, vite build y oxlint", "0 errores", "Código compilable en backend, web y APK Android."),
      ("Advertencias de análisis estático", "Hallazgos de oxlint en 27 archivos", "15 advertencias", "Concentradas en hooks de React; requieren refactorización."),
      ("Tiempo promedio de respuesta API", "Rango medido en operaciones CRUD sin bcrypt", "4.05 – 32.94 ms", "Respuesta ágil y adecuada para atención en mostrador."),
    ),
  ),
  caption: [Métricas de calidad calculadas a partir de las pruebas reales ejecutadas.],
) <tab:metricas>

El análisis conjunto de la Tabla 8 indica que el sistema posee una base funcional y de seguridad madura en el backend, respaldada por el 100 % de aprobación en sus 86 pruebas de integración y tiempos de respuesta menores a 35 ms en operaciones regulares. Sin embargo, evaluar una sola métrica sería insuficiente: la tasa de defectos corregidos del 71.43 % y las 15 advertencias estáticas del frontend muestran que la calidad del código cliente aún requiere un ciclo de limpieza antes del despliegue definitivo, además de incorporar pruebas de rendimiento bajo concurrencia cuando el servidor sea desplegado en producción.

=== Propuestas de mejora de la calidad

Con base en los defectos abiertos, los riesgos identificados y las pruebas pendientes por la etapa del proyecto, se establecen cuatro acciones concretas de mejora continua. La Tabla 9 detalla cada problema, la acción correctiva, el módulo impactado y el mecanismo objetivo para verificar su efectividad.

#figure(
  latte-table(
    columns: (1.3fr, 1.7fr, 1fr, 1.5fr),
    headers: ("Problema o riesgo", "Acción de mejora propuesta", "Módulo afectado", "Verificación de efectividad"),
    rows: (
      ("15 advertencias en hooks de React (DEF-06)", "Refactorizar las llamadas iniciales en useEffect, memorizar callbacks y separar hooks del contexto de autenticación.", "Vistas y componentes de frontend/src", "Ejecutar npm run lint en frontend y obtener 0 errores y 0 advertencias."),
      ("Falta de análisis estático en servidor (DEF-07)", "Configurar oxlint o ESLint con reglas de TypeScript en backend/package.json e integrarlo a la revisión previa a commits.", "Configuración de backend", "Ejecutar npm run lint en backend con salida limpia y reglas activas."),
      ("Ausencia de pruebas automatizadas de UI y flujo offline", "Añadir pruebas de integración o extremo a extremo con Playwright para validar la cola offline y la responsividad móvil.", "Frontend Web y Capacitor", "Ejecutar suite E2E automatizada con 100 % de escenarios críticos aprobados."),
      ("Validación de concurrencia y seguridad en VPS", "Ejecutar pruebas de carga con k6 simulando ventas simultáneas en las tres sedes y auditoría pasiva con OWASP ZAP.", "API Backend en entorno staging", "Mantener tiempo de respuesta p95 menor a 300 ms y cero hallazgos críticos de seguridad."),
    ),
  ),
  caption: [Plan de acciones correctivas y mejora continua de la calidad para Editorial QSY.],
) <tab:mejoras>

#v(8pt)
#line(length: 100%)
#v(4pt)

== CUESTIONARIO

1. *¿Cuál es la diferencia entre aseguramiento de calidad (QA) y control de calidad (QC)?* \
   El aseguramiento de calidad tiene un enfoque preventivo orientado al proceso de desarrollo y busca evitar que se introduzcan defectos mediante estándares, revisiones de requisitos, inspecciones de diseño y análisis estático continuo. El control de calidad, en cambio, tiene un enfoque detectivo orientado al producto ya construido y busca identificar defectos existentes mediante la ejecución de pruebas funcionales, de integración, de seguridad o de rendimiento. Ambos enfoques son complementarios y deben operar juntos durante todo el ciclo de vida del proyecto.

2. *¿Qué diferencias existen entre las pruebas funcionales y no funcionales?* \
   Las pruebas funcionales verifican qué hace el sistema frente a los requisitos establecidos, comprobando que cada operación produzca los resultados esperados tanto con entradas válidas como ante datos incorrectos o incompletos. Las pruebas no funcionales evalúan cómo realiza el sistema dichas operaciones, midiendo atributos de calidad como el tiempo de respuesta, la resistencia bajo carga, la protección contra accesos no autorizados, la facilidad de uso, la compatibilidad entre dispositivos y la capacidad de recuperación ante fallos.

3. *¿Por qué es importante realizar pruebas durante las diferentes etapas del desarrollo de software?* \
   Evaluar la calidad de manera progresiva desde el análisis de requisitos hasta la implementación permite detectar ambigüedades, fallos de diseño y defectos de lógica en el momento en que corregirlos resulta menos costoso y complejo. Postergar las pruebas hasta la etapa final acumula errores interdependientes entre módulos, incrementa el riesgo de retrasos en la entrega y puede obligar a rediseñar componentes completos cuando el sistema ya está integrado.

4. *¿Qué ventajas y limitaciones presentan las pruebas automatizadas frente a las pruebas manuales?* \
   Las pruebas automatizadas permiten repetir grandes volúmenes de escenarios en pocos segundos, eliminan errores humanos de ejecución, facilitan las pruebas de regresión tras cada cambio y se integran directamente en flujos de integración continua. No obstante, exigen inversión inicial de tiempo para programarlas y mantenerlas, resultan frágiles ante cambios frecuentes de interfaz gráfica y no sustituyen el criterio humano para evaluar aspectos visuales o de usabilidad, ámbito donde las pruebas manuales conservan una ventaja clara.

5. *¿Qué es una prueba de regresión y en qué situaciones debería utilizarse?* \
   Una prueba de regresión consiste en volver a ejecutar casos de prueba previamente aprobados después de introducir una modificación en el software, con el fin de confirmar que los cambios no han degradado ni roto funcionalidades existentes. Debe utilizarse tras corregir un defecto, agregar un nuevo módulo o historia de usuario, actualizar dependencias o refactorizar la estructura interna del código y la base de datos.

6. *¿Cómo se puede determinar si un software cumple con los criterios de calidad establecidos?* \
   El cumplimiento se determina contrastando evidencias objetivas y métricas cuantitativas obtenidas durante las pruebas contra los objetivos y umbrales definidos previamente en el Plan de Gestión de la Calidad. Para emitir un diagnóstico confiable es necesario evaluar múltiples indicadores en conjunto, tales como el porcentaje de pruebas aprobadas, la cobertura de requisitos, la severidad de los defectos abiertos y el comportamiento en rendimiento o seguridad, evitando basar la decisión en una métrica aislada.

7. *¿Por qué es importante registrar y clasificar los defectos encontrados durante las pruebas?* \
   Documentar cada defecto con pasos reproducibles, módulo afectado, resultado esperado y resultado obtenido evita pérdidas de información y agiliza el diagnóstico por parte del desarrollador responsable. Asimismo, clasificarlos por severidad y prioridad permite al equipo atender primero las fallas que comprometen datos o bloquean operaciones esenciales, mantener trazabilidad de su ciclo de vida hasta el cierre y analizar patrones recurrentes para mejorar el proceso de desarrollo.

#v(8pt)
#line(length: 100%)
#v(2.5pt)

== CONCLUSIONES

- El proyecto de Editorial QSY cuenta actualmente con 16 de 19 historias de usuario implementadas y verificadas, logrando una cobertura del 84.21 % del backlog total y un 100 % de aprobación en sus 86 pruebas automatizadas de integración del backend ejecutadas en 12.64 segundos.
- La combinación de pruebas automatizadas de API, análisis estático con oxlint, compilación de producción con Vite y pruebas manuales en un teléfono Android físico permitió identificar siete defectos reales y cerrar el 100 % de los hallazgos de severidad alta antes de integrar el Sprint 5.
- El cálculo de métricas integradas demostró que la estabilidad del núcleo transaccional del servidor es alta, con tiempos de respuesta entre 4.05 ms y 32.94 ms en operaciones regulares, pero evidenció dos frentes pendientes de mejora: la eliminación de las 15 advertencias de hooks en React y la incorporación de un linter estático en el backend.
- Aplicar el Plan de Gestión de la Calidad adaptado a la etapa real del sistema permitió documentar con transparencia las evaluaciones aún diferidas, como las pruebas de carga y seguridad en entorno de servidor, estableciendo un plan verificable de acciones correctivas para la fase de preproducción.

#v(8pt)
#line(length: 100%)
#v(2.5pt)

= RETROALIMENTACIÓN GENERAL

// Este apartado se reserva para las observaciones y correcciones del docente (no se llena nada)
#v(0.8cm)

#line(length: 100%)
#v(2.5pt)

= REFERENCIAS Y BIBLIOGRAFÍA

- Project Management Institute. *Guía de los Fundamentos para la Dirección de Proyectos (Guía del PMBOK®)*, 7.ª edición. Newtown Square, PA: PMI, 2021.
- International Organization for Standardization. *ISO/IEC 25010:2023 — Systems and software engineering — Systems and software Quality Requirements and Evaluation (SQuaRE) — Product quality model*. Ginebra: ISO, 2023.
- Iquira Becerra, D. *Guía de Laboratorio N.° 08: Plan de Gestión de la Calidad*. Escuela Profesional de Ingeniería de Sistemas, Universidad Nacional de San Agustín de Arequipa, 2026.
- Node.js Foundation. #link("https://nodejs.org/api/test.html")[Documentación oficial de Node.js Test Runner].
- Oxc Project. #link("https://oxc.rs/docs/guide/usage/linter.html")[Documentación oficial de Oxlint — JavaScript/TypeScript Linter].
- Ionic Team. #link("https://capacitorjs.com/docs/android")[Documentación oficial de Capacitor para Android].

#v(4pt)
#line(length: 100%)
