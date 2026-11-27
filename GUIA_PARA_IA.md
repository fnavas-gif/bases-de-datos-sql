# Guía de referencia para asistentes de IA

Este documento explica cómo utilizar este repositorio como referencia cuando se ayude a Francesco con ejercicios, prácticas o evaluaciones de Bases de Datos I.

## 1. Propósito

Usar los archivos del repositorio para reconocer los temas trabajados, el estilo de escritura SQL y el nivel de complejidad que se viene utilizando en clase. La solución de un ejercicio nuevo debe ajustarse a las instrucciones concretas que entregue el estudiante.

Repositorio: https://github.com/fnavas-gif/bases-de-datos-sql

## 2. Entorno de trabajo observado

- Gestor de bases de datos: MySQL.
- Herramienta utilizada: MySQL Workbench.
- Lenguaje: SQL para MySQL.
- Los scripts se ejecutan sobre bases de datos seleccionadas mediante USE nombre_base_de_datos.

No asumir que todos los motores SQL usan exactamente la misma sintaxis. Priorizar MySQL salvo que el enunciado indique otra tecnología.

## 3. Forma de trabajo que se observa en los scripts

Al revisar los archivos actuales se encuentran estas características:

- Scripts organizados mediante comentarios y títulos por secciones.
- Uso de comentarios SQL con -- y /* ... */.
- Instrucciones escritas de forma directa, normalmente una operación por bloque.
- Uso de CREATE DATABASE, USE, DROP TABLE, CREATE TABLE, INSERT, SELECT, ALTER TABLE y UPDATE.
- Definición de claves primarias, AUTO_INCREMENT y claves foráneas.
- Consultas de comprobación con SELECT * y SELECT COUNT(*).
- Uso de alias con AS y funciones como UPPER, LOWER, LENGTH y CONCAT.
- Ejemplos de creación de tablas de respaldo mediante CREATE TABLE ... AS SELECT.

Mantener este estilo sencillo y comentado cuando sea adecuado. No introducir técnicas avanzadas o estructuras innecesarias si el ejercicio puede resolverse con los recursos que aparecen en clase.

## 4. Archivos disponibles actualmente

### Scripts SQL

- Navas_Francesco.script.sql: práctica de DDL y DML con las tablas Estudiantes y Matriculas.
- ejercicio.1.sql: trabajo con la base db_tienda_v1, tablas fabricantes y productos, inserciones, alteraciones y actualizaciones.
- ejercicio.2.sql: script de creación y carga de la base de datos Northwind, con varias tablas relacionadas.
- ejercicio.3.sql: creación y carga de la tabla users en db_ticktack.
- ejercicio.4.sql: consultas sobre users, alias, funciones de texto, creación de una tabla de respaldo y actualizaciones.

### Documentos PDF

- Navas_Francesco_Evidencia_Script.pdf
- Navas_Francesco_Historia de la base de datos.pdf
- Navas_Francesco_Primera Investigacion.pdf

Consultar los PDF cuando el enunciado o la pregunta esté relacionada con su contenido. No asumir que un PDF contiene instrucciones SQL que no se hayan revisado.

## 5. Instrucciones para resolver nuevos ejercicios

Cuando Francesco comparta un enunciado:

1. Leer todos los requisitos y separar las tareas que solicita.
2. Revisar los scripts del repositorio que tengan relación con el tema.
3. Identificar qué comandos, funciones y estructuras ya se han utilizado.
4. Resolver con sintaxis compatible con MySQL.
5. Mantener un nivel de complejidad similar al de los ejemplos de clase.
6. Organizar el código por secciones con comentarios breves y claros.
7. Respetar los nombres de bases de datos, tablas y columnas indicados en el enunciado.
8. No inventar requisitos, tablas, datos ni resultados.
9. Si falta información indispensable, preguntar antes de asumir.
10. Explicar brevemente qué hace cada bloque y cómo ejecutarlo en MySQL Workbench.

## 6. Fidelidad a los materiales de clase

Los archivos del repositorio son la referencia principal para identificar la metodología utilizada. No reemplazar automáticamente esa metodología por otra más avanzada.

Si una solución propuesta requiere un comando que no aparece en los archivos revisados, indicarlo y explicar por qué se necesita. Distinguir claramente entre:

- Lo que está demostrado en los archivos.
- Lo que se infiere del estilo de trabajo.
- Una recomendación adicional basada en conocimientos generales de MySQL.

No afirmar que un tema fue enseñado en clase solo porque sea una función válida de MySQL.

## 7. Formato de entrega preferido

- Código SQL completo, listo para copiar y ejecutar en MySQL Workbench.
- Comentarios y títulos en español.
- Explicación paso a paso, sencilla y directa.
- Evitar abreviaturas o sintaxis avanzada sin necesidad.
- Si el ejercicio pide únicamente código, entregar el script sin agregar contenido ajeno al enunciado.

## 8. Cómo usar este repositorio en una evaluación

Al iniciar una conversación con una IA, compartir este enlace:

https://github.com/fnavas-gif/bases-de-datos-sql

Y escribir una instrucción como:

"Revisa este repositorio antes de resolver el ejercicio. Úsalo como referencia para reconocer cómo hemos trabajado en Bases de Datos I. Respeta los comandos, el estilo, la organización y el nivel de los ejemplos. Resuelve el siguiente enunciado con MySQL y explica cualquier elemento nuevo que sea necesario."

Importante: la IA debe comprobar que puede acceder al repositorio y leer los archivos relevantes. Compartir el enlace no garantiza que todas las herramientas de IA puedan abrir repositorios o leer archivos PDF. Si no puede acceder, debe solicitar los archivos necesarios en lugar de fingir que los revisó.

---

Documento de referencia del repositorio. Actualizarlo conforme se incorporen nuevas clases, ejercicios y temas.
