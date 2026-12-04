# Andinist Bolivia · Plan de mejora del informe
4 de diciembre de 2026 · 8 fases · 48 tareas

**Estado inicial** — Ninguna fase ejecutada. El [Excel de seguimiento](Revision_Andinist.xlsx) conserva los estados vigentes. Los números de abajo son los ID de la hoja Tareas.

## Cómo ejecutar «haz la fase N»

1. Leer este plan, el Excel vigente y la última versión del informe en DOCUMENTACION/Final de SAAAAA. Ejecutar únicamente las fases solicitadas. Si se pide una fase adelantada, avanzar lo independiente y registrar las dependencias.
2. Partir del [Word original](Andinist_Bolivia_Informe_Diagramas_Actualizados.docx). En la primera intervención crear Informe_Final_Andinist_Bolivia.docx y continuar siempre sobre esa copia acumulativa. Preservar el original y los cambios del equipo.
3. Consultar el [PDF de referencia de VERSO](Referencias/VERSO.pdf) en cada fase. Conservar su autoría y mantenerlo separado de la entrega. Usar su organización como guía. Redactar contenido propio con los datos de Andinist Bolivia. Para hechos técnicos contrastar implementación, migraciones y pruebas. Para estructura seguir la consigna docente.
4. Aplicar las mejoras directamente al Word y actualizar los anexos relacionados. Evitar mencionar ramas, repositorios, VERSO o el plan dentro del informe académico. Mantener el alcance documental.
5. Verificar los cambios. En el Excel registrar estado, fecha, archivo, sección y evidencia por ID. Actualizar también Pendientes BD cuando corresponda. Justificar No aplica. Dejar en curso lo que falte comprobar.
6. Guardar un commit por fase en SAAAAA, verificar la publicación y comunicar enlaces, tareas resueltas y pendientes. Mantener este plan y el seguimiento separados de la entrega académica.

## Mapa de ejecución

| Fase | Trabajo | ID del Excel |
|---|---|---|
| 1 | Base de datos | 7, 8, 9, 10, 11, 12, 22, 23, 24 |
| 2 | UML y arquitectura | 6, 13, 14, 15, 16, 26, 27, 31, 44 |
| 3 | Modelos UWE | 25, 28, 29, 30 |
| 4 | Investigación y redacción académica | 4, 38, 39, 40, 41, 42 |
| 5 | Scrum, trazabilidad y pruebas | 18, 19, 20, 43 |
| 6 | Investigación Operativa II | 45 |
| 7 | APA 7, estructura e índices | 1, 2, 3, 5, 17, 32, 33, 34, 35, 36, 37, 47 |
| 8 | Control final y entrega | 21, 46, 48 |

Orden sugerido de 1 a 8. La fase 2 usa los datos de la 1. La 3 reutiliza UML. La 6 alimenta las conclusiones. Repetir la actualización de índices al cierre aunque la fase 7 ya esté terminada.

**Guía de lectura de VERSO** — Usar la numeración impresa. Consultar I–VII para índices, 4–5 para antecedentes, 39–96 para UML y datos, 100–126 para UWE y 130–166 para diccionario y dominios. Conservar el desarrollo propio de pruebas, IO II, conclusiones y recomendaciones.

Las páginas y cifras de las fichas siguientes corresponden al diagnóstico inicial. Localizar cada elemento por título tras repaginar. La prioridad P1 es alta, P2 media y P3 de acabado.

## Fase 1. Base de datos

Comparar migraciones, SQL y anexo B por objeto y columna. Partir de 52 tablas y 7 vistas. Resolver las 79 descripciones vacías y documentar dominios, unidades, claves y acciones de borrado. Contrastar con una base temporal si está disponible.

**Resultado esperado** — Actualizar el anexo y entregar diccionario editable y esquema sin datos. Registrar diferencias y distinguir revisión estática de ejecución comprobada.

### Tarea 7 · P1 · 97–128

El SQL v6 contiene 41 CREATE TABLE, incluido sessions. El Word enumera 52 tablas y 7 vistas. El diccionario v5 sí menciona propuestas_asignacion.

Conciliar por nombre con migraciones y una base de prueba actualizada. Versionar juntos SQL, diccionario y diagramas. Registrar exclusiones de infraestructura. No borrar objetos por diferencia de conteos.

### Tarea 8 · P1 · B1–B52

Faltan detalles de tamaño y precisión que VERSO explicita. En v6 roles.nom es varchar(50), reservas.cod varchar(20) y pagos.mto numeric(10,2).

Verificar contra la versión final y escribir el tipo completo en Tipo. Indicar precisión y escala, zona horaria y límites cuando correspondan. Dejar text sin longitud ficticia.

### Tarea 9 · P1 · B10 y B45–B52

36 descripciones vacías en tablas, incluida passkeys.name.

Completar los campos de la hoja Pendientes BD. Explicar función, unidad y significado de valores especiales. Revisar que ninguna descripción quede vacía.

### Tarea 10 · P1 · B53–B59

Las siete vistas tienen 43 descripciones vacías.

Indicar por vista qué representa cada fila, origen, filtros, agrupación y uso. Describir cada resultado, unidad, redondeo y significado de NULL. Validar con un ejemplo ficticio.

### Tarea 11 · P1 · 97–128

Falta un catálogo consolidado de dominios como la tabla 42 de VERSO, pp. 162–166.

Crear una tabla con dominio, campos, tipo, formato, unidad, valores, regla y ejemplo. Empezar por reservas.est, est_pag, moneda, coordenadas, fechas y probabilidades. Separar CHECK de validación en aplicación.

### Tarea 12 · P1 · B22, B27–B28

Las FK ya indican destino. Falta hacer visible el efecto de borrar una referencia.

Documentar acciones reales. En v6 reservas.sal_tur_id restringe el borrado y usr_id admite SET NULL. Aclarar que un NULL por eliminación no demuestra por sí solo una reserva de invitado.

### Tarea 22 · P2 · B1–B59

Se usan abreviaturas como sal_tur_id, rsv_id y mto. El PDF independiente contiene un glosario.

Recuperar y ampliar el glosario. Añadir índice alfabético de objetos, módulo y página. Distinguir guion, NULL, cadena vacía y valor calculado.

### Tarea 23 · P2 · 97–128

Ya hay PK, FK, U, nulos y notas de unicidad compuesta.

Conservarlos. Añadir índices relevantes, restricciones compuestas y reglas de integridad con nombres verificables. Dar un ejemplo de prevención de duplicados.

### Tarea 24 · P2 · 97–128

La finalidad aparece a menudo en la nota final. En tablas partidas se pierde el contexto.

Anteponer una frase sobre el objeto. Repetir cabeceras y señalar continuación cuando haga falta. Evitar una hoja por tabla corta. Revisar B2, B5 y B58.

## Fase 2. UML y arquitectura

Actualizar modelo lógico y físico. Contrastar secuencias y colaboraciones. Integrar las actividades en diseño. Modelar reserva, pago y salida y revisar los demás módulos cuando tengan estados reales. Mantener Markov. Separar despliegue, MVC y correo opcional con Spring Boot.

**Resultado esperado** — Insertar figuras legibles con estética StarUML, conservar editables y comprobar mensajes, cardinalidades y márgenes.

### Tarea 6 · P1 · 49–60

Falta un modelo lógico identificado entre las clases y el físico. VERSO lo distingue en p. 95.

Recuperar DOCUMENTACION/Hito 4/07_Base_de_Datos/02_Modelo_Logico.png como punto de partida. Actualizar entidades, cardinalidades, opcionalidad y tablas puente. Incluir panorama y ampliaciones.

### Tarea 13 · P1 · 55–60

El despliegue físico comparte apartado con cinco modelos de datos.

Mover despliegue junto a arquitectura. Separar modelo conceptual, lógico y físico. Añadir una leyenda de PK, FK, U y multiplicidades.

### Tarea 14 · P1 · 83 y 179–188

El estado explícito es el de Markov. VERSO dedica pp. 82–92 a estados. Ya existen diez actividades en E11–E20.

Crear una sección de estados. Priorizar reserva, pago y salida. Marcar inicio, eventos, condiciones y finales según estados reales. Remitir a Markov por separado. Ampliar por módulo solo si la rúbrica lo exige.

### Tarea 15 · P1 · 15, 169–188

Las actividades no tienen entrada propia en el cuerpo.

Añadir subsección con una actividad central o referencia precisa a E11–E20. Explicar decisiones, responsables y excepciones. Evitar duplicar las diez imágenes.

### Tarea 16 · P1 · 28–38

Las secuencias concentran texto pequeño, especialmente la figura 17 de reserva.

Imprimir al 100 %. Recortar aire, exportar desde el editable y dividir flujos extensos en principal y alternativas. Verificar mensajes, retornos y condiciones sin ampliar la pantalla.

### Tarea 26 · P2 · 28–48

Hay 11 secuencias y 10 colaboraciones. La secuencia adicional trata el correo de boletos.

Explicar la diferencia. Vincular DS-M05 con DC-M05 y repetir por módulo. Verificar participantes, orden de mensajes y alternativas de fallo. Añadir colaboración del correo si se exige correspondencia completa.

### Tarea 27 · P2 · 49–54

La figura 34 y las clases detalladas tienen alta densidad.

Agregar una guía de lectura. Diferenciar clases de dominio, clases MVC y tablas físicas. Verificar multiplicidades entre tour, salida, reserva, participante, comprobante y pago.

### Tarea 31 · P2 · 16–77 y E

Varias notas repiten la procedencia sin explicar la decisión modelada.

Añadir al texto de cada familia una lectura concreta. En reserva, explicar dónde se comprueba el último cupo y qué sucede si se agotó. Citar figuras por número.

### Tarea 44 · P2 · 38, 55 y 77–79

El texto describe dos rutas de correo y despliegue opcional de Spring Boot.

Unificar dibujo y explicación. Identificar flujo normal, servicio opcional, reintentos y confirmación del envío. Distinguir despliegue probado de configuración prevista.

## Fase 3. Modelos UWE

Ordenar contenido, navegación, proceso y presentación alrededor de Reservar tour. Revisar los 11 casos con estereotipos, paquetes y navegación por módulo. Mostrar catálogo, elección de salida y confirmación o boleto.

**Resultado esperado** — Conectar cada pantalla con su acción y revisar la vista integrada. Evitar duplicar diagramas equivalentes.

### Tarea 25 · P2 · 17–27

Hay 11 casos con estereotipos según el texto. M07b amplía M07. VERSO separa UML y UWE.

Incluir leyenda de estereotipos y relación actor–objetivo. Revisar include y extend. Mantener una sola serie si satisface la consigna. Añadir versión UML independiente solo si la piden.

### Tarea 28 · P2 · 61–76

El apartado de mapa incluye navegación, contenido, presentación, proceso y síntesis.

Dar subtítulos a las cuatro perspectivas. Identificar las diez navegaciones por módulo y explicar el paso de elegir salida a reservar, pagar y obtener boleto.

### Tarea 29 · P2 · 73–76

Hay un modelo de presentación independiente de elección de salida. VERSO muestra tres pantallas, pp. 123–125.

Complementar con catálogo y confirmación o boleto. Incluir estados sin cupo y error de pago. Identificar qué acción lleva a cada pantalla. Es una ampliación sugerida.

### Tarea 30 · P2 · 16, 76, 169–178

Existen paquetes generales, por sprint y una vista integrada de reserva.

Distinguir organización del software, planificación y modelos UWE. Si se exige paquete UWE general, agrupar contenido, navegación, proceso y presentación con dependencias justificadas.

## Fase 4. Investigación y redacción académica

Contrastar la guía docente antes de resolver el salto del capítulo 3 al 5. Investigar tres antecedentes comparables, justificar el aporte, revisar costos y sustentar el tratamiento de datos personales con fuentes aplicables.

**Resultado esperado** — Integrar el texto, cotejar citas y referencias en ambos sentidos e identificar supuestos. Evitar inventar entrevistas, costos o normas.

### Tarea 4 · P1 · 9–11

Ambos informes pasan del capítulo 3 al 5.

Consultar la plantilla de la materia. Si reserva el 4, conservar la numeración exigida y aclarar su alcance. En caso contrario renumerar o desarrollar el capítulo previsto. Actualizar referencias cruzadas.

### Tarea 38 · P2 · 88–89

Hay 18 referencias y sangría francesa. Siete son del equipo, 2026a–g.

Cruzar citas y lista en ambos sentidos. Identificar versiones y acceso académico de documentos internos. Sustituir autocitas circulares por evidencia primaria. Revisar sufijos tras ordenar.

### Tarea 39 · P2 · 84, 88–89

Harris figura como reedición de 1990 de un trabajo de 1913.

Verificar edición y cita con ambas fechas si corresponde. Revisar cursivas, DOI, títulos y autor institucional. Diferenciar material propio, adaptado y reproducido en las notas.

### Tarea 40 · P2 · 5–6

VERSO compara tres antecedentes de proyectos. Aquí predominan institución y problema.

Añadir antecedentes comparables con fuente, contexto, función, limitación y aporte aplicable. Cerrar con la diferencia concreta de coordinar plazas, equipo y personal.

### Tarea 41 · P2 · 5–10

VERSO separa importancia, aporte y justificación legal. Aquí hay justificación técnica, económica y social.

Explicitar beneficiarios y aporte medible. Incorporar apartado de tratamiento de datos de menores, salud, ubicación y consentimiento con fuentes aplicables verificadas. No afirmar cumplimiento sin evidencia.

### Tarea 42 · P2 · 7–8

La tabla 2 presenta costos de referencia.

Precisar fecha, moneda, fuente, horas del equipo, gastos recurrentes y supuestos. Distinguir estimaciones de desembolsos y evitar prometer ahorro sin línea base.

## Fase 5. Scrum, trazabilidad y pruebas

Cruzar los 45 RF, 20 RNF y 52 historias con los diez sprints. Revisar puntos, horas y fechas. Documentar RNF-10 y repetir el ensayo comparable si hay entorno. Explicar la prueba omitida.

**Resultado esperado** — Entregar matriz editable y resumen en el informe. Vincular cada resultado con evidencia fechada. Mantener visibles incumplimientos y pruebas pendientes.

### Tarea 18 · P1 · 78–79, 86 y 147

RNF-10 supera el límite del 50 %. Se informa +149,6 % en búsqueda y +158,3 % en confirmación.

Marcar incumplido en ese ensayo. Agregar p95 inicial y final, unidad, escenario, fecha, fórmula y repetición comparable. Conservar el resultado anterior.

### Tarea 19 · P1 · 78–79 y 95

El ensayo citado del 14/11 precede al cierre programado del 25/11. Reporta 195 aprobadas, una omitida y 1.038 aserciones.

Identificar versión, motivo de omisión y alcance. Actualizar evidencia de cambios posteriores. Separar laboratorio, integración pendiente y validación con la agencia.

### Tarea 20 · P1 · 10–15 y anexos C–E

Hay 45 RF, 20 RNF y 52 historias. La información está repartida.

Crear matriz con ID, objetivo, HU, sprint, diagrama, tabla, prueba, resultado y evidencia. Admitir relaciones múltiples. Verificar cobertura de los 65 requisitos y justificar excepciones.

### Tarea 43 · P2 · 13–15 y 90–96

Hay diez sprints y un burndown de 113 puntos.

Conciliar puntos, fechas y horas con los archivos Scrum. Explicar desviaciones y distinguir serie planificada de avance observado. Vincular tareas con HU y criterio de terminado.

## Fase 6. Investigación Operativa II

Desarrollar colas M/M/c/K, Markov, EOQ y asignación. Para cada modelo explicar problema, variables, unidades, fórmula, sustitución, resultado, interpretación y uso en el panel.

**Resultado esperado** — Recalcular un ejemplo por modelo y contrastar con la implementación. Identificar datos ilustrativos y decisiones que requieren aprobación humana.

### Tarea 45 · P2 · 80–85

El informe ya desarrolla colas, Markov, EOQ y asignación.

Revisar subíndices en ecuaciones editables, unidades y conversión de días a horas. Mostrar un cálculo reproducible por modelo, supuestos y decisión. Identificar datos ilustrativos y aprobación humana.

## Fase 7. APA 7, estructura e índices

Aplicar la plantilla institucional y APA 7. Conservar logo y nombres comprobados. Revisar títulos, anexos, tablas partidas, citas y lenguaje. Generar índices automáticos de contenido, tablas y figuras con enlaces.

**Resultado esperado** — Comprobar en Word o indicar el editor usado. Actualizar campos, comprobar rótulos y revisar páginas horizontales. Los conteos iniciales pueden cambiar.

### Tarea 1 · P1 · 2–3

Faltan listas de tablas y figuras. VERSO las separa en III–VII.

Crear dos listas automáticas con número, título y página. Incluir anexos. El inventario inicial contiene 95 rótulos de tabla y 86 de figura. Recontar tras editar.

### Tarea 2 · P1 · 2–3

Las 53 entradas actuales coinciden con sus páginas en la exportación. PAGEREF actualiza números, pero la lista de títulos es manual.

Generar la tabla de contenido a partir de estilos. Conservar sangrías, puntos guía y enlaces. Probar que un nuevo título aparece al actualizar.

### Tarea 3 · P1 · 4, 61–76, 80–85, 169–188

Resumen y familias UWE son difíciles de localizar. El anexo 5 reúne dos familias.

Incluir Resumen, listas, apartados UWE, actividades y estados. Añadir accesos por grupo de tablas del diccionario. Evitar 52 títulos de tablas en el índice general.

### Tarea 5 · P1 · 90–188

Anexos 1–5 con rótulos A–E. El lector debe inferir que B22 pertenece al segundo anexo.

Unificar como Apéndices A–E o mantener el nombre institucional con equivalencia explícita. Citar cada anexo desde el cuerpo.

### Tarea 17 · P1 · 1

Faltan asignatura y fecha completa. VERSO identifica materia. El docente consignado es distinto.

Confirmar curso, código si existe, docente, nombres y fecha. Incorporar Andinist Bolivia al título o subtítulo. Mantener logo y semestre si la facultad los pide.

### Tarea 32 · P2 · 1–4

Carta, numeración continua desde portada, cuerpo TNR 12, doble espacio, alineación izquierda y sangría de 1,27 cm ya están configurados. Portada con márgenes superior 2,26 e inferior 0,71 cm.

Si rige APA estudiantil, regularizar a 2,54 cm y ajustar espacios para una sola portada. Conservar excepciones institucionales documentadas. Evitar copiar la paginación romana por costumbre.

### Tarea 33 · P2 · 4

El resumen ya distingue ensayos y pendientes. La etiqueta dice Palabras clave con punto.

Usar etiqueta en cursiva seguida de dos puntos, términos separados por comas y resumen sin sangría inicial. Revisar posición según plantilla.

### Tarea 34 · P2 · 2–3 y 15–77

Introducción salta de estilo Título 1 a 3. Se usan cinco niveles numerados.

Corregir jerarquía sin saltos. Si se exige APA estricta, adaptar los niveles 4 y 5 al formato en línea y revisar numeración. Si hay guía institucional, seguir su estructura.

### Tarea 35 · P2 · Todo el informe

Hay 160 estructuras de tabla de Word. Incluyen fichas RF/RNF y fragmentos. Solo 95 tienen rótulo de tabla.

Clasificar fichas como formularios o tablas citables. Usar secuencias y referencias automáticas por familia. Conservar número en negrita y título en cursiva arriba, notas necesarias abajo y pocas líneas horizontales.

### Tarea 36 · P2 · 163–165

El sprint 7 usa D8a, D8b y D8c.

Si es una tabla continua, usar D8 con encabezado repetido. Si son independientes, dar títulos distintos y números sucesivos. Actualizar D9–D11 y la lista.

### Tarea 37 · P2 · 84–85, 88–89

La tabla 13 deja S3 y la nota en otra página. La referencia de Koch queda partida.

Mantener juntas tablas cortas y referencias cuando quepan. En tablas largas repetir encabezados. Revisar que no queden títulos aislados.

### Tarea 47 · P3 · Todo el informe

Aparecen términos como dashboards, check-in, offline y burndown.

Definir siglas y anglicismos en el primer uso. Unificar guía, chofer, salida, reserva y asistencia. Mantener identificadores técnicos literales y revisar tildes de nombres con cada integrante.

## Fase 8. Control final y entrega

Relacionar los seis objetivos con resultados y límites. Revisar cada página, márgenes, notas, legibilidad, referencias cruzadas y enlaces. Regenerar índices después de la última edición.

**Resultado esperado** — Entregar Informe_Final_Andinist_Bolivia.docx y PDF equivalente, anexos editables y Excel actualizado. Informar cualquier pendiente real antes de declarar cerrada la entrega.

### Tarea 21 · P1 · Versión final

La paginación cambiará al insertar listas y nuevos modelos.

Actualizar campos, exportar PDF con marcadores y probar enlaces al inicio, mitad y final de cada lista. Buscar referencias rotas. Entregar Word y PDF equivalentes con fecha de revisión.

### Tarea 46 · P2 · 10–11 y 86–87

Hay seis objetivos específicos y conclusiones agrupadas. VERSO deja solo títulos en su p. 129.

Conservar el desarrollo propio. Relacionar cada objetivo con evidencia, resultado y límite. Priorizar recomendaciones con responsable y criterio de cierre.

### Tarea 48 · P3 · Word y PDF

Las imágenes medidas permanecen dentro de los márgenes laterales en la exportación revisada.

Conservar horizontales útiles. Verificar contraste, flechas, texto alternativo y lectura impresa en figuras 17, 34 y 61. Repetir el control después de editar.
