# 1. GITHUB APPS

Este repositorio contiene varias aplicaciones de práctica de SQL y prototipos. Cada carpeta incluye una app HTML/JS independiente para ejecutar y visualizar bases de datos SQLite en el navegador.

## Carpetas y funcionalidades

### `SQL_Learning_Lab_DDL_03`

- Aplicación para practicar DDL (Data Definition Language) con ejemplos rápidos de SQL.
- Incluye editor SQL, botones para cargar ejemplos (crear tabla, insertar datos, etc.), y visualización de tablas creadas.
- Permite reiniciar la base de datos y ejecutar comandos con atajos de teclado.

### `SQL_Learning_Lab_DML_03`

- App de domótica para practicar DML (Data Manipulation Language) usando una casa con habitaciones y sensores.
- Permite ejecutar consultas SQL para añadir, modificar o consultar sensores y habitaciones.
- Incluye botones para inicializar la BD, generar sentencias UPDATE automáticamente y actualizar la vista.

### `SQL_Learning_Lab_DML_04`

- Editor SQL para practicar comandos DDL y DML.
- Incluye visualización de resultados en tablas, cambios de color en la interfaz según el éxito de los comandos, y panel para ver estructuras de tablas.
- Soporta ejecución de consultas y visualización gráfica de la base de datos.

### `SQL_Learning_Lab_MisTareas_02`

- App para gestionar tareas y categorías usando SQL.
- Permite crear, editar y borrar tareas, marcarlas como terminadas, urgentes o para hoy.
- Incluye organización por categorías con paneles colapsables y generación automática de consultas SQL.
- Editor de SQL con visualización de tablas y datos en tiempo real.
- La cabecera cambia de color aleatoriamente cuando un comando se ejecuta correctamente, y se vuelve roja en caso de error.
- Incluye un área de resultados que muestra las consultas SELECT en formato de tabla.
- Botones para ejecutar, borrar el editor, inicializar la base de datos, eliminar la base de datos y actualizar la vista de tablas.
- Muestra la estructura de cada tabla (`PRAGMA table_info`) y sus datos actuales.
- Calcula restricciones como `NOT NULL`, `DEFAULT`, `PRIMARY KEY`, `AUTOINCREMENT`, `UNIQUE` y `CHECK`.
- Utiliza `sql.js` desde CDN y presenta una vista gráfica de las tablas creadas.

### `SQL_Learning_Lab_MisTareas_02`

- App de gestión de tareas con SQL en el navegador.
- Permite crear tareas, modificarlas, borrarlas y marcarlas como terminadas.
- Marca tareas como `urgentes` y/o `Hoy`.
- Clasifica tareas por categorías, urgentes y hoy.
- Permite editar categorías y colapsar/expandir secciones por categorías, urgentes y hoy.
- Genera consultas SQL desde la interfaz para aplicar cambios en las tareas.

## Cómo usar

1. Abre la carpeta de la aplicación que quieras probar.
2. Abre `index.html` en un navegador moderno.
3. Usa los controles de la interfaz para ejecutar SQL, inicializar o eliminar la base de datos.

> Nota: algunas apps usan `sql.js` desde CDN, mientras que `SQL_Learning_Lab_DML_03` también incluye `sql-wasm.js` local.
