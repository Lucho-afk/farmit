# Friend Slop: Farm It — backlog propuesto

**Destino:** proyecto Jira `SCRUM`. **Estado:** backlog creado y verificado en Jira: 19 épicas, 68 tareas y 136 subtareas. Las prioridades P0, P1 y P2 se identifican con etiquetas; el campo de prioridad de Jira conserva su valor predeterminado.

**Consulta:** [incidencias de Friend Slop en Jira](https://lucianoleone.atlassian.net/issues/?jql=project%20%3D%20SCRUM%20AND%20labels%20%3D%20friend-slop)

| Referencia | Épica en Jira |
| --- | --- |
| E01 | [SCRUM-5](https://lucianoleone.atlassian.net/browse/SCRUM-5) |
| E02 | [SCRUM-18](https://lucianoleone.atlassian.net/browse/SCRUM-18) |
| E03 | [SCRUM-28](https://lucianoleone.atlassian.net/browse/SCRUM-28) |
| E04 | [SCRUM-38](https://lucianoleone.atlassian.net/browse/SCRUM-38) |
| E05 | [SCRUM-51](https://lucianoleone.atlassian.net/browse/SCRUM-51) |
| E06 | [SCRUM-58](https://lucianoleone.atlassian.net/browse/SCRUM-58) |
| E07 | [SCRUM-71](https://lucianoleone.atlassian.net/browse/SCRUM-71) |
| E08 | [SCRUM-78](https://lucianoleone.atlassian.net/browse/SCRUM-78) |
| E09 | [SCRUM-88](https://lucianoleone.atlassian.net/browse/SCRUM-88) |
| E10 | [SCRUM-104](https://lucianoleone.atlassian.net/browse/SCRUM-104) |
| E11 | [SCRUM-117](https://lucianoleone.atlassian.net/browse/SCRUM-117) |
| E12 | [SCRUM-127](https://lucianoleone.atlassian.net/browse/SCRUM-127) |
| E13 | [SCRUM-137](https://lucianoleone.atlassian.net/browse/SCRUM-137) |
| E14 | [SCRUM-150](https://lucianoleone.atlassian.net/browse/SCRUM-150) |
| E15 | [SCRUM-163](https://lucianoleone.atlassian.net/browse/SCRUM-163) |
| E16 | [SCRUM-173](https://lucianoleone.atlassian.net/browse/SCRUM-173) |
| E17 | [SCRUM-183](https://lucianoleone.atlassian.net/browse/SCRUM-183) |
| E18 | [SCRUM-196](https://lucianoleone.atlassian.net/browse/SCRUM-196) |
| E19 | [SCRUM-215](https://lucianoleone.atlassian.net/browse/SCRUM-215) |

## Cómo leerlo

- La jerarquía es **épica → tarea → subtarea**. Cada tarea incluye descripción, criterios de aceptación y subtareas explicadas. Sus identificadores `E01`, `T01.01`, etc. son referencias del borrador incluidas en los títulos, no claves de Jira.
- **P0**: primera versión jugable. **P1**: crecimiento posterior a validar el ciclo. **P2**: ampliaciones opcionales. El orden de cada grupo es orientativo; las dependencias se indican cuando afectan el inicio.
- Supuestos por validar: PC, cooperativo para 1–4 personas, economía compartida, días de juego y cierre semanal. Cámara, estilo artístico, motor, plataforma de distribución y conexión por internet siguen sin decidirse. Los números de precios y tiempos son configurables y se deciden con pruebas.
- El directorio actual contiene un proyecto Godot llamado `ROMPEALMAS5000`; no se asumió que pertenezca a este juego. Confirmar antes de reutilizarlo.
- Al cargar en Jira: verificar tipos de incidencia disponibles, campos obligatorios, proyecto y vínculos padre; revisar incidencias existentes antes de crear para evitar duplicados. No asignar responsables, fechas, sprints ni estimaciones sin acordarlos. Los criterios se verifican también en multijugador y tras guardar/cargar cuando corresponda.

## E01 — Visión y preproducción · P0

**Objetivo:** decidir qué juego se va a construir, para quién y cómo se medirá el primer resultado.

### T01.01 — Definir visión y alcance inicial
**Descripción:** convertir el documento inicial en una visión breve, con pilares, público, ciclo y límites del prototipo.  
**Aceptación:** el equipo puede explicar el ciclo, la condición de derrota y qué incluye y excluye la primera versión.
- **Subtarea:** redactar visión y pilares: cooperación libre, presión económica, conducción y consecuencias compartidas.
- **Subtarea:** separar el prototipo, la primera versión y las ideas posteriores; registrar dudas y decisiones abiertas.

### T01.02 — Decidir cámara, controles y plataforma
**Descripción:** comparar perspectivas y entradas en función de granja, carga y conducción; validar plataforma y cantidad de jugadores.  
**Aceptación:** hay una decisión documentada con motivos y una prueba que cubre las tres actividades principales.
- **Subtarea:** prototipar las perspectivas candidatas y comprobar visibilidad e interacción con cajas.
- **Subtarea:** registrar decisión de cámara, teclado/mando, plataforma y límites de jugadores, dejando explícitas las hipótesis no validadas.

### T01.03 — Elegir motor y arquitectura inicial
**Descripción:** evaluar herramientas en función de experiencia, red, físicas, exportación y mantenimiento; verificar si el proyecto Godot existente tiene relación con esta iniciativa.  
**Aceptación:** motor y enfoque inicial aprobados por el equipo; no se reutiliza código ajeno al juego sin confirmación.
- **Subtarea:** comparar alternativas y realizar una prueba pequeña de red y conducción en el motor elegido.
- **Subtarea:** documentar estructura de proyecto, responsabilidades de la simulación y riesgos técnicos principales.

### T01.04 — Preparar plan de validación y organización
**Descripción:** acordar hitos, definición de terminado, registro de decisiones y pruebas con jugadores.  
**Aceptación:** existe un plan con hitos observables y criterios para continuar o corregir el prototipo.
- **Subtarea:** definir indicadores de duración, comprensión, participación y diversión, sin fijar metas arbitrarias.
- **Subtarea:** acordar tablero, convención de incidencias, responsables de decisiones y forma de registrar errores.

## E02 — Base técnica y herramientas · P0

**Objetivo:** disponer de un proyecto reproducible y fácil de mantener. Depende de T01.03.

### T02.01 — Crear proyecto y control de versiones
**Descripción:** preparar repositorio, estructura del juego y tratamiento de recursos grandes.  
**Aceptación:** otra persona puede obtener el proyecto y ejecutarlo siguiendo instrucciones.
- **Subtarea:** crear estructura de escenas, código, datos, recursos y pruebas; configurar archivos excluidos.
- **Subtarea:** documentar instalación, versión de herramientas, copias de seguridad y flujo de cambios.

### T02.02 — Crear mapa de pruebas y compilación
**Descripción:** construir un escenario con granja, depósito, camino, destino y marcadores temporales.  
**Aceptación:** el mapa arranca desde una versión ejecutable y permite recorrer todas las zonas.
- **Subtarea:** bloquear distancias y volúmenes con geometría provisional y puntos de aparición.
- **Subtarea:** preparar exportación de PC y registrar pasos para generar y probar una versión.

### T02.03 — Preparar diagnóstico y configuración
**Descripción:** facilitar la localización de fallos y la modificación de valores de juego.  
**Aceptación:** los errores relevantes pueden identificarse y los parámetros de prueba no requieren reescribir la lógica.
- **Subtarea:** establecer registros para eventos, fallos de red y guardado sin incluir secretos del usuario.
- **Subtarea:** centralizar parámetros de tiempo, cultivos y economía en datos editables.

## E03 — Personaje e interacciones · P0

**Objetivo:** que cada jugador pueda recorrer el mundo y actuar con claridad.

### T03.01 — Implementar movimiento y cámara
**Descripción:** desarrollar el controlador de personaje para la perspectiva elegida.  
**Aceptación:** el personaje se desplaza por el mapa, colisiona correctamente y la cámara mantiene visibilidad suficiente.
- **Subtarea:** implementar movimiento, orientación y colisiones con parámetros ajustables.
- **Subtarea:** implementar cámara y sensibilidad; probar escaleras, obstáculos y bordes del mapa.

### T03.02 — Crear interacción contextual
**Descripción:** permitir identificar y usar objetos dentro del alcance del personaje.  
**Aceptación:** el jugador ve qué puede utilizar y no puede activar objetos fuera de alcance.
- **Subtarea:** detectar y priorizar el objeto interactuable según distancia, dirección y obstáculos.
- **Subtarea:** mostrar nombre, acción disponible y resultado o motivo de rechazo.

### T03.03 — Levantar y transportar objetos
**Descripción:** permitir que los jugadores tomen, lleven y suelten cajas.  
**Aceptación:** una caja tiene un único portador y puede dejarse en una ubicación válida sin duplicarse.
- **Subtarea:** implementar toma, transporte y colocación con respuesta visual clara.
- **Subtarea:** resolver colisiones, ubicaciones inválidas y abandono de la caja al desconectarse el portador.

## E04 — Cooperativo y sincronización · P0

**Objetivo:** ejecutar el ciclo compartido con un estado coherente para todos. Depende de la arquitectura de T01.03.

### T04.01 — Crear y unir partida
**Descripción:** implementar anfitrión, unión de jugadores y salida de sesión para el entorno de prueba.  
**Aceptación:** hasta cuatro jugadores pueden entrar, verse identificados y abandonar sin bloquear a los demás.
- **Subtarea:** crear sesión, unirse, gestionar cupos y comunicar errores de conexión.
- **Subtarea:** crear personajes en puntos válidos y mostrar quién está conectado.

### T04.02 — Sincronizar mundo y acciones
**Descripción:** definir una fuente de verdad y sincronizar movimientos, interacciones y recursos compartidos.  
**Aceptación:** los jugadores observan resultados coherentes y dos acciones simultáneas no duplican dinero ni objetos.
- **Subtarea:** sincronizar movimiento y estado inicial para jugadores que se incorporan durante la partida, si se habilita esa opción.
- **Subtarea:** validar acciones de parcelas, inventario, compras y cajas; resolver solicitudes concurrentes.

### T04.03 — Sincronizar vehículo y carga
**Descripción:** compartir conductor, acompañantes, posición, choques y estado de cajas.  
**Aceptación:** hay un único conductor y todos ven un resultado coherente al conducir, chocar y descargar.
- **Subtarea:** sincronizar entrada, salida y movimiento del camión con el enfoque de autoridad acordado.
- **Subtarea:** sincronizar carga y consecuencias de impactos; probar latencia y desconexión del conductor.

### T04.04 — Recuperar desconexiones y definir conexión final
**Descripción:** proteger el estado de la partida ante salidas y definir cómo se conectarán los jugadores por internet.  
**Aceptación:** los recursos permanecen coherentes tras una desconexión y se documenta qué ocurre si abandona el anfitrión.
- **Subtarea:** recuperar o liberar objetos, asientos y acciones reservadas por un jugador desconectado.
- **Subtarea:** evaluar invitaciones, reconexión y requisitos de plataforma; implementar lo elegido para la versión objetivo.

## E05 — Tiempo y calendario · P0

**Objetivo:** dar ritmo a cultivos, pedidos y cierres semanales.

### T05.01 — Implementar reloj y días
**Descripción:** crear reloj compartido con cambios de día y semana, y velocidad configurable.  
**Aceptación:** todos ven la misma hora y los cambios se ejecutan una sola vez.
- **Subtarea:** implementar avance, cambio de día y eventos temporales deterministas.
- **Subtarea:** definir cuándo se pausa el tiempo y cómo se restaura desde una partida guardada.

### T05.02 — Mostrar calendario y avisos
**Descripción:** comunicar fechas de pedidos, gastos y eventos próximos.  
**Aceptación:** los jugadores pueden consultar plazos y reciben avisos antes de vencimientos configurados.
- **Subtarea:** crear vista de día, hora, semana y eventos pendientes.
- **Subtarea:** añadir avisos compartidos sin bloquear las tareas de los jugadores.

## E06 — Cultivos y trabajo agrícola · P0

**Objetivo:** completar la producción con dos cultivos diferenciados. Depende de E03 y E05.

### T06.01 — Crear parcelas y datos de cultivo
**Descripción:** modelar parcelas, estados y parámetros editables para papa y tomate.  
**Aceptación:** cada parcela refleja correctamente preparación, tipo de cultivo y estado; los cultivos tienen costos y ritmos configurables.
- **Subtarea:** crear estados de terreno y transición entre vacío, preparado, plantado, creciendo y listo.
- **Subtarea:** definir datos de semillas, crecimiento, agua, rendimiento y representación por etapa.

### T06.02 — Comprar semillas y plantar
**Descripción:** permitir adquirir semillas con dinero compartido y sembrarlas en parcelas válidas.  
**Aceptación:** la compra descuenta el saldo una sola vez y plantar consume una semilla sin permitir duplicaciones.
- **Subtarea:** crear catálogo con cantidad, precio, confirmación y mensajes de fondos o espacio insuficientes.
- **Subtarea:** implementar preparación de terreno y plantación con validación de inventario y estado.

### T06.03 — Regar y hacer crecer plantas
**Descripción:** avanzar el crecimiento según el tiempo y el estado de riego.  
**Aceptación:** el jugador distingue las necesidades de agua y una planta descuidada crece más lento según las reglas definidas.
- **Subtarea:** implementar riego, consumo o disponibilidad de agua si se incluye y cálculo de crecimiento.
- **Subtarea:** mostrar etapas y señales visibles de falta de agua; ajustar valores durante pruebas.

### T06.04 — Cosechar y crear productos
**Descripción:** convertir cultivos maduros en productos almacenables y liberar la parcela.  
**Aceptación:** solo se cosecha una vez, se obtiene la cantidad indicada y se trata correctamente la falta de espacio.
- **Subtarea:** validar madurez y generar productos o cajas con tipo y cantidad.
- **Subtarea:** manejar cosecha simultánea, parcela liberada y recuperación tras desconexión.

## E07 — Inventario, depósito y compras · P0

**Objetivo:** registrar y mover recursos compartidos sin pérdidas ni duplicados.

### T07.01 — Crear inventario y depósito limitado
**Descripción:** registrar semillas y productos por tipo, cantidad y ubicación.  
**Aceptación:** el equipo consulta existencias y capacidad, y no se supera el límite configurado.
- **Subtarea:** definir entidades de producto, capacidad y operaciones de añadir, retirar y transferir.
- **Subtarea:** crear vista compartida de existencias y mensajes ante capacidad insuficiente.

### T07.02 — Transportar entre depósito y mundo
**Descripción:** conectar cajas físicas con el inventario lógico de la granja y el camión.  
**Aceptación:** cada unidad existe en una sola ubicación y se conserva al moverla o guardar la partida.
- **Subtarea:** implementar entrada y salida de cajas desde el depósito.
- **Subtarea:** validar transferencias simultáneas y fallidas sin pérdida de recursos.

## E08 — Clientes y pedidos · P0

**Objetivo:** dar motivos concretos para producir y entregar. Depende de E05 y E07.

### T08.01 — Crear catálogo de clientes y ofertas
**Descripción:** definir una verdulería y un restaurante con destinos, productos y condiciones diferentes.  
**Aceptación:** cada cliente ofrece pedidos válidos con pago, cantidad, destino y plazo visibles.
- **Subtarea:** definir datos de clientes, destinos y reglas de generación de pedidos.
- **Subtarea:** preparar ofertas iniciales equilibrables y evitar pedidos imposibles por configuración evidente.

### T08.02 — Implementar teléfono y aceptación
**Descripción:** permitir consultar, aceptar o rechazar ofertas desde un punto de la granja.  
**Aceptación:** el equipo ve las condiciones antes de aceptar y el pedido aparece una sola vez para todos.
- **Subtarea:** crear interacción con teléfono y lista de clientes y ofertas.
- **Subtarea:** registrar aceptación concurrente, disponibilidad y estados de cada pedido.

### T08.03 — Gestionar ciclo del pedido
**Descripción:** registrar preparación, entrega, vencimiento y resultado.  
**Aceptación:** el pedido muestra estado correcto y aplica las condiciones pactadas para cantidades parciales y retrasos.
- **Subtarea:** modelar estados y transición ante entrega, cancelación o vencimiento.
- **Subtarea:** definir y mostrar si cada cliente acepta entregas parciales, bonificaciones y penalizaciones.

## E09 — Camión, ruta y entregas · P0

**Objetivo:** convertir la logística en una actividad jugable. Depende de E03, E04, E07 y E08.

### T09.01 — Implementar conducción básica
**Descripción:** crear un camión manejable con conductor y lugar para acompañante.  
**Aceptación:** los jugadores pueden entrar, conducir, detenerse y salir sin quedar atrapados.
- **Subtarea:** ajustar aceleración, frenado, dirección y colisiones para el estilo elegido.
- **Subtarea:** controlar ocupación, entrada/salida y recuperación ante atascos en pruebas.

### T09.02 — Cargar y asegurar cajas
**Descripción:** permitir organizar una carga limitada y mantener correspondencia con el inventario.  
**Aceptación:** se reconoce qué cajas están cargadas, su cantidad y capacidad restante.
- **Subtarea:** implementar zonas de carga, validación de capacidad y descarga manual.
- **Subtarea:** definir estabilidad inicial y señales visuales de carga aceptada o mal ubicada.

### T09.03 — Construir ruta y destinos
**Descripción:** conectar la granja con dos clientes mediante un recorrido de prueba.  
**Aceptación:** cada destino es identificable y accesible; la ruta ofrece al menos un tramo que requiera cuidado.
- **Subtarea:** construir camino, curvas, obstáculos, señalización y puntos de entrega.
- **Subtarea:** medir tiempos de viaje y corregir tramos donde el vehículo quede bloqueado.

### T09.04 — Aplicar impactos y pérdidas
**Descripción:** vincular conducción brusca y choques con el estado de la mercadería.  
**Aceptación:** un impacto suficientemente fuerte produce una consecuencia comunicada y consistente para todos.
- **Subtarea:** definir umbrales configurables de daño o pérdida y las reglas de recuperación de cajas.
- **Subtarea:** mostrar qué se dañó y actualizar la carga disponible para pedidos.

### T09.05 — Completar una entrega y cobrar
**Descripción:** validar producto, cantidad, horario y condiciones al llegar al cliente.  
**Aceptación:** se consume solo lo entregado, se registra el resultado y se paga una única vez.
- **Subtarea:** comparar carga y requisitos, incluyendo entregas parciales cuando estén permitidas.
- **Subtarea:** calcular pago y mostrar desglose de bonificación o penalización a todo el equipo.

## E10 — Economía y derrota · P0

**Objetivo:** crear presión económica comprensible, sin administración excesiva.

### T10.01 — Implementar saldo y movimientos
**Descripción:** mantener una cuenta compartida de ingresos y gastos.  
**Aceptación:** compras y pagos aparecen en el saldo e historial sin cobros ni descuentos duplicados.
- **Subtarea:** crear operaciones validadas de ingreso y gasto con control de concurrencia.
- **Subtarea:** mostrar saldo, historial y próximos compromisos financieros.

### T10.02 — Implementar cierre semanal
**Descripción:** calcular y cobrar gastos al terminar la semana.  
**Aceptación:** se avisa el monto por adelantado, se cobra una vez y se avanza si hay fondos suficientes.
- **Subtarea:** definir reglas configurables de gastos y estimación visible.
- **Subtarea:** crear resumen de cierre con ingresos, gastos, saldo y próxima semana.

### T10.03 — Resolver derrota y reinicio
**Descripción:** terminar la partida cuando el equipo no puede cumplir el pago, según dificultad seleccionada.  
**Aceptación:** la pantalla explica causa y resultado; el jugador puede iniciar otra partida sin arrastrar el estado anterior.
- **Subtarea:** detectar falta de fondos y mostrar resultado compartido.
- **Subtarea:** implementar reinicio limpio y verificar límite exacto cuando el saldo coincide con el gasto.

### T10.04 — Equilibrar primera semana
**Descripción:** configurar costos, producción, plazos y pagos usando partidas de prueba.  
**Aceptación:** se documentan escenarios de éxito y error, y existe una ruta razonable para cubrir gastos sin exigir una ejecución perfecta.
- **Subtarea:** construir hoja de cálculo con precios, rendimientos, duración y gastos.
- **Subtarea:** probar en solitario y con grupos; ajustar valores y registrar resultados.

## E11 — Interfaz y organización cooperativa · P0/P1

**Objetivo:** comunicar objetivos, recursos y decisiones compartidas.

### T11.01 — Construir interfaz básica · P0
**Descripción:** mostrar información necesaria durante el ciclo principal.  
**Aceptación:** los jugadores encuentran saldo, hora, próximo gasto, pedidos e indicaciones de interacción sin instrucciones externas.
- **Subtarea:** crear indicadores de dinero, tiempo, inventario y objetivo actual.
- **Subtarea:** mostrar pedidos, estado de carga, mensajes de error y resumen de entrega.

### T11.02 — Crear pizarrón y calendario · P1
**Descripción:** ofrecer un punto compartido para organizar actividades y fechas.  
**Aceptación:** el equipo consulta pedidos activos, cultivos listos y vencimientos con datos actualizados.
- **Subtarea:** mostrar lista de pedidos y situación general de cultivos y entregas.
- **Subtarea:** integrar calendario con fechas y eventos relevantes para todos.

### T11.03 — Agregar marcadores e historial · P1
**Descripción:** facilitar la coordinación sin imponer roles.  
**Aceptación:** los jugadores pueden señalar un lugar y consultar compras, ventas y pedidos recientes.
- **Subtarea:** implementar avisos compartidos para riego, cosecha y máquinas con señales claras.
- **Subtarea:** crear historial limitado de acciones relevantes con actor y momento cuando corresponda.

## E12 — Guardado, menús y primera partida · P0

**Objetivo:** permitir empezar, continuar y terminar una partida de forma confiable.

### T12.01 — Crear menús y flujo de sesión
**Descripción:** conectar inicio, creación o carga, unión de jugadores, pausa y salida.  
**Aceptación:** el usuario puede completar el flujo sin comandos de desarrollo y recibe mensajes de error claros.
- **Subtarea:** implementar menú principal, nueva partida, carga y opciones de sesión.
- **Subtarea:** definir pausa en cooperativo y salida segura del anfitrión.

### T12.02 — Guardar y cargar estado completo
**Descripción:** persistir tiempo, economía, parcelas, depósito, camión, carga, pedidos y progreso.  
**Aceptación:** una partida reanudada conserva el estado coherente y no duplica ni pierde recursos.
- **Subtarea:** definir formato versionado, momentos de guardado y escritura segura ante interrupciones.
- **Subtarea:** restaurar referencias y probar guardado con cultivos activos, cajas cargadas y pedidos pendientes.

### T12.03 — Guiar los primeros minutos
**Descripción:** enseñar progresivamente las acciones necesarias para una primera entrega.  
**Aceptación:** jugadores nuevos pueden plantar, aceptar un pedido y entregar con ayudas consultables.
- **Subtarea:** diseñar objetivos iniciales y mensajes contextuales breves.
- **Subtarea:** validar con personas que no conocen el juego y corregir puntos de confusión.

## E13 — Crecimiento y mejoras · P1

**Objetivo:** crear decisiones de inversión después de validar el ciclo. Depende de E06–E10 y E12.

### T13.01 — Comprar expansión de terreno
**Descripción:** habilitar una parcela vecina a cambio de dinero compartido.  
**Aceptación:** el costo es visible, la compra solo ocurre una vez y el terreno permanece disponible al cargar.
- **Subtarea:** definir límite de terreno inicial, precio y características de la parcela vecina.
- **Subtarea:** implementar compra, habilitación, sincronización y persistencia.

### T13.02 — Agregar mejoras iniciales
**Descripción:** ofrecer mejoras de riego, capacidad del depósito y sujeción de carga.  
**Aceptación:** cada mejora muestra costo y efecto, se compra una sola vez y cambia el juego de forma comprobable.
- **Subtarea:** crear catálogo de mejoras, validación de compra y aplicación de efectos.
- **Subtarea:** implementar y equilibrar regadera, depósito ampliado y correas; guardar su estado.

### T13.03 — Aumentar desafíos con el progreso
**Descripción:** desbloquear pedidos, clientes y gastos más exigentes con señales anticipadas.  
**Aceptación:** la progresión permite aprovechar las mejoras y los próximos cambios son visibles.
- **Subtarea:** definir reglas de desbloqueo y crecimiento de gastos y cantidades.
- **Subtarea:** probar varias semanas y ajustar curvas según tiempo disponible y producción.

### T13.04 — Ampliar mejoras de granja y camión · P2
**Descripción:** incorporar opciones adicionales según lo validado: aspersores, tanques, invernaderos, motor, neumáticos o refrigeración.  
**Aceptación:** cada mejora elegida tiene costo, beneficio, límites y mantenimiento comunicados.
- **Subtarea:** priorizar mejoras según problemas observados y diseñar contrapartidas.
- **Subtarea:** implementar las seleccionadas, su persistencia y compatibilidad con la economía.

## E14 — Calidad, reputación y negociación · P1

**Objetivo:** profundizar decisiones comerciales. Depende de pedidos y entregas funcionales.

### T14.01 — Implementar calidad y conservación
**Descripción:** relacionar cuidado, almacenamiento y daños con el valor del producto.  
**Aceptación:** el jugador ve el estado de la mercadería y comprende cómo afecta el pago.
- **Subtarea:** definir reglas configurables de calidad, frescura y deterioro.
- **Subtarea:** aplicar efectos de riego, tiempo y daño; mostrar calidad en depósito y entrega.

### T14.02 — Crear reputación y relaciones
**Descripción:** registrar reputación general y confianza de cada cliente.  
**Aceptación:** cumplir o fallar pedidos modifica valores visibles y desbloquea consecuencias definidas.
- **Subtarea:** definir niveles, cambios, recuperación de confianza y pérdida temporal de clientes.
- **Subtarea:** aplicar resultados de entrega y desbloquear ofertas según reglas documentadas.

### T14.03 — Agregar negociación de pedidos
**Descripción:** permitir proponer precio, cantidad o plazo con pistas sobre preferencias del cliente.  
**Aceptación:** la oferta final y el riesgo de rechazo son comprensibles antes de confirmar.
- **Subtarea:** diseñar opciones y pistas para cada tipo de cliente.
- **Subtarea:** implementar respuesta del cliente, aceptación y condiciones finales compartidas.

### T14.04 — Crear contratos recurrentes · P2
**Descripción:** ofrecer acuerdos de varias entregas con ingresos previsibles y obligaciones futuras.  
**Aceptación:** el calendario muestra todas las entregas comprometidas y sus consecuencias.
- **Subtarea:** definir pagos, frecuencia, cancelación y reglas de incumplimiento.
- **Subtarea:** generar pedidos vinculados y mostrar compromisos en calendario y finanzas.

## E15 — Clima y eventos · P1

**Objetivo:** generar situaciones anticipables que obliguen a adaptar planes.

### T15.01 — Crear sistema de eventos y pronóstico
**Descripción:** programar eventos positivos y negativos con avisos configurables.  
**Aceptación:** los eventos ocurren una sola vez para todos y sus efectos y duración se muestran con claridad.
- **Subtarea:** definir calendario, probabilidades o reglas y límites de acumulación.
- **Subtarea:** presentar pronóstico, avisos y finalización de eventos.

### T15.02 — Implementar lluvia y sequía
**Descripción:** conectar clima con riego y condiciones del viaje.  
**Aceptación:** la lluvia riega según reglas visibles y la sequía incrementa la necesidad de agua de forma predecible.
- **Subtarea:** aplicar efectos de clima a cultivos y persistir estados.
- **Subtarea:** ajustar ruta o conducción durante lluvia y comunicar la diferencia.

### T15.03 — Implementar eventos comerciales y de producción
**Descripción:** agregar al menos oferta de semillas, pedido urgente y una plaga.  
**Aceptación:** cada evento presenta una decisión viable y su resultado se registra para todo el equipo.
- **Subtarea:** crear descuento de proveedor y oferta urgente con condiciones explícitas.
- **Subtarea:** crear plaga recuperable y tratamiento con costo y consecuencias visibles.

## E16 — Procesamiento y envíos tercerizados · P1/P2

**Objetivo:** ampliar las opciones de producción y logística sin desplazar la conducción.

### T16.01 — Implementar primera cadena de procesamiento · P1
**Descripción:** permitir transformar tomates en salsa en una estación adquirible.  
**Aceptación:** la estación consume la cantidad correcta, respeta el tiempo y produce salsa almacenada sin duplicación.
- **Subtarea:** crear compra, ubicación y datos de receta y tiempo de la cocina.
- **Subtarea:** implementar entrada, procesamiento, salida, interrupción y persistencia.

### T16.02 — Vender producto procesado · P1
**Descripción:** conectar la salsa con al menos un pedido y una entrega.  
**Aceptación:** un cliente acepta y paga salsa siguiendo las condiciones mostradas.
- **Subtarea:** agregar producto, capacidad y presentación en inventario y camión.
- **Subtarea:** configurar cliente y pedido y equilibrar margen frente a la venta de tomates.

### T16.03 — Contratar entrega tercerizada · P2
**Descripción:** ofrecer retiro y envío con tarifa, franjas y límites visibles.  
**Aceptación:** el pedido se recoge y resuelve según las condiciones pactadas y su tarifa se cobra una vez.
- **Subtarea:** implementar selección de pedido, preparación de carga, horario y tarifa.
- **Subtarea:** resolver retiro, llegada, rechazo y persistencia de envíos pendientes.

## E17 — Dirección artística y producción audiovisual · P0/P1

**Objetivo:** comunicar estados y dar identidad coherente al juego.

### T17.01 — Definir guía visual y sonora · P0
**Descripción:** elegir estilo, referencias, colores, tipografía y tono de sonido.  
**Aceptación:** existe una guía con ejemplos y criterios de legibilidad para cultivo, carga e interfaz.
- **Subtarea:** explorar dirección de personajes, granja, camión y mundo en relación con la cámara elegida.
- **Subtarea:** definir señales visuales y sonoras para agua, madurez, daño y urgencia.

### T17.02 — Crear recursos principales · P1
**Descripción:** reemplazar recursos provisionales prioritarios por arte coherente con el diseño validado.  
**Aceptación:** personaje, cultivos, herramientas, cajas y vehículo se reconocen y funcionan en juego.
- **Subtarea:** crear modelos o recursos, materiales y estados de plantas y cajas.
- **Subtarea:** integrar escenario, depósito, clientes y rutas con presupuesto de rendimiento acordado.

### T17.03 — Animar acciones principales · P1
**Descripción:** representar movimiento, cultivo, transporte y conducción.  
**Aceptación:** cada acción tiene inicio y final reconocibles y se reproduce coherentemente en cooperativo.
- **Subtarea:** crear animaciones de desplazamiento, plantar, regar y cosechar.
- **Subtarea:** crear animaciones de caja y vehículo; integrar transiciones y sincronización necesarias.

### T17.04 — Integrar audio y música · P1
**Descripción:** sonorizar acciones, interfaz, motor y momentos de tensión.  
**Aceptación:** las acciones relevantes tienen respuesta audible y los volúmenes se pueden ajustar.
- **Subtarea:** producir e integrar efectos para herramientas, agua, cajas, teléfono y conducción.
- **Subtarea:** incorporar música y controles independientes de volumen; verificar licencias.

## E18 — Pruebas, accesibilidad y lanzamiento · P0/P1

**Objetivo:** convertir la primera versión en una experiencia estable y publicable.

### T18.01 — Probar ciclo completo y casos límite · P0
**Descripción:** probar desde nueva partida hasta cierre semanal, en solitario y en equipo.  
**Aceptación:** se registra el resultado de cada prueba y no quedan defectos que impidan completar el ciclo acordado.
- **Subtarea:** cubrir compra, cultivo, pedido, carga, entrega, cobro, derrota y reinicio.
- **Subtarea:** probar concurrencia, inventario lleno, entrega parcial, desconexión y guardado en momentos críticos.

### T18.02 — Realizar pruebas con jugadores · P0
**Descripción:** observar sesiones con personas que no conocen el juego.  
**Aceptación:** se registran comprensión, duración, participación y problemas; las correcciones prioritarias quedan en el backlog.
- **Subtarea:** preparar sesiones con una, dos y hasta cuatro personas, según disponibilidad.
- **Subtarea:** observar sin dirigir, recopilar comentarios y ordenar hallazgos por impacto.

### T18.03 — Ajustar accesibilidad y configuración · P1
**Descripción:** incorporar opciones que faciliten jugar y comprender información.  
**Aceptación:** los ajustes acordados funcionan, se conservan y la información importante no depende solo del color.
- **Subtarea:** implementar controles de audio, cámara, resolución y reasignación según alcance elegido.
- **Subtarea:** revisar contraste, tamaño de texto, señales redundantes y subtítulos pertinentes.

### T18.04 — Optimizar y estabilizar · P1
**Descripción:** revisar rendimiento, estabilidad y experiencia en conexiones variables.  
**Aceptación:** el juego cumple los objetivos de rendimiento que acuerde el equipo y supera sesiones largas de prueba.
- **Subtarea:** medir escenas con muchas plantas, cajas y jugadores; corregir cuellos de botella.
- **Subtarea:** probar latencia, pérdida de conexión y recuperación; resolver fallos prioritarios.

### T18.05 — Preparar distribución y lanzamiento · P1
**Descripción:** reunir versión candidata, materiales de tienda, créditos y soporte.  
**Aceptación:** la versión candidata se instala y ejecuta, y los materiales y licencias están revisados.
- **Subtarea:** generar compilación, instrucciones, requisitos, créditos y revisión de licencias.
- **Subtarea:** preparar página, capturas, tráiler, canal de errores y lista de verificación de publicación.

### T18.06 — Organizar soporte posterior · P2
**Descripción:** preparar clasificación y corrección de problemas después de publicar.  
**Aceptación:** existe un procedimiento para priorizar bloqueos, comunicar actualizaciones y proteger partidas guardadas.
- **Subtarea:** definir recepción de informes y prioridad para pérdida de progreso, conexión y bloqueos.
- **Subtarea:** establecer proceso de publicación de correcciones y revisión de compatibilidad de guardados.

## E19 — Ampliaciones opcionales · P2

**Objetivo:** conservar ideas para evaluar después de validar y estabilizar el juego principal.

### T19.01 — Evaluar animales y cadenas adicionales
**Descripción:** diseñar animales y productos como huevos, leche o lana sin comprometer el ciclo base.  
**Aceptación:** se decide qué cadena desarrollar con costo, cuidado, beneficio y efecto en el equilibrio documentados.
- **Subtarea:** investigar dentro del diseño qué tareas y recursos requiere cada animal.
- **Subtarea:** prototipar una cadena y probar si agrega decisiones interesantes.

### T19.02 — Evaluar mercado dinámico y ferias
**Descripción:** explorar cambios de precio y ventas directas con beneficios y riesgos.  
**Aceptación:** hay reglas comprensibles y una prueba que demuestra su impacto en la planificación.
- **Subtarea:** definir demanda, temporada y límites para fluctuaciones anunciadas.
- **Subtarea:** prototipar una feria con tiempo de venta y riesgo de mercadería sobrante.

### T19.03 — Evaluar personal y personalización
**Descripción:** explorar ayuda contratada y opciones cosméticas para la granja y el camión.  
**Aceptación:** se separan costos y capacidades del personal de las opciones visuales; las decisiones se priorizan con pruebas.
- **Subtarea:** diseñar tareas, capacidad y costo de trabajadores contratados.
- **Subtarea:** definir decoración, pintura y ropa, y cómo se guardan y comparten.

### T19.04 — Definir dificultades y modo libre
**Descripción:** ofrecer distintas presiones económicas y una modalidad sin derrota por gastos.  
**Aceptación:** las reglas de cada modo se explican antes de iniciar y persisten durante la partida.
- **Subtarea:** definir gastos, plazos y opciones de recuperación para modos relajado, estándar y difícil.
- **Subtarea:** definir modo libre, selección y compatibilidad con guardado y cooperativo.

## Hitos y orden sugerido

1. **Decisiones y base:** E01–E02; elegir cámara y motor antes de comprometer arquitectura.
2. **Prueba cooperativa:** E03–E04 y mapa de E02; probar cajas, movimiento y red temprano.
3. **Ciclo agrícola y comercial:** E05–E08 y E10; conectar cultivo, inventario, pedidos y dinero.
4. **Entrega completa:** E09, interfaz P0 de E11 y E12; completar la primera semana de principio a fin.
5. **Validación:** T10.04 y T18.01–T18.02; ajustar antes de ampliar el alcance.
6. **Crecimiento:** E13, E14, E15 y primeras tareas de E16 según resultados de pruebas.
7. **Producción y salida:** E17–E18; trabajar audio, arte y calidad de manera gradual.
8. **Opcionales:** E19 y tareas P2 según recursos y evidencia de diversión.

## Definición de terminado propuesta

Una tarea está terminada cuando cumple sus criterios, funciona en la versión objetivo y fue revisada; sus errores relevantes quedan resueltos o registrados. Si modifica estado compartido o persistente, se verifica con varios jugadores y tras guardar/cargar. Los cambios de diseño y parámetros se documentan cuando afectan a otros sistemas.
