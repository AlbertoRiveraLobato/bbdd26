-- ============================================================================
-- GUIÓN DE COMANDOS DCL EN MYSQL 8.0+ (1.º FP - ASIR / DAM / DAW)
-- (Gestión de Usuarios, Privilegios con GRANT/REVOKE y Roles)
-- ============================================================================
-- REQUISITO PREVIO: Ejecutar conectado como 'root' o usuario con privilegio GRANT OPTION.
-- Se apoya sobre la base de datos 'fp_empresa_db' y su tabla 'empleados'.


-- ============================================================================
-- 0. SCRIPT DE CREACIÓN E INSERCIÓN DE DATOS DE PRUEBA (ENTORNO DE PRÁCTICA)
-- ============================================================================
DROP DATABASE IF EXISTS fp_empresa_db;
CREATE DATABASE fp_empresa_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE fp_empresa_db;

CREATE TABLE departamentos (
    id_dept INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    ubicacion VARCHAR(50) NOT NULL,
    presupuesto DECIMAL(10, 2) NOT NULL
);

CREATE TABLE empleados (
    id_emp INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(80) NOT NULL,
    puesto VARCHAR(50) NOT NULL,
    salario DECIMAL(8, 2) NOT NULL,
    fecha_alta DATE NOT NULL,
    comision DECIMAL(8, 2) DEFAULT NULL,
    id_dept INT,
    CONSTRAINT fk_emp_dept FOREIGN KEY (id_dept) REFERENCES departamentos(id_dept)
        ON DELETE SET NULL ON UPDATE CASCADE
);

INSERT INTO departamentos (nombre, ubicacion, presupuesto) VALUES
('Desarrollo', 'Madrid', 150000.00),
('Sistemas y Redes', 'Madrid', 120000.00),
('Ciberseguridad', 'Barcelona', 180000.00),
('Soporte Técnico', 'Valencia', 75000.00),
('Recursos Humanos', 'Sevilla', 60000.00);

INSERT INTO empleados (nombre, apellidos, puesto, salario, fecha_alta, comision, id_dept) VALUES
('Ana', 'García López', 'Desarrolladora Backend', 3200.00, '2021-03-15', 250.00, 1),
('Carlos', 'Martínez Ruiz', 'Administrador de Sistemas', 2950.00, '2020-06-01', NULL, 2),
('Elena', 'Sánchez Pérez', 'Analista SOC', 3600.00, '2022-01-10', 400.00, 3),
('David', 'Fernández Gómez', 'Desarrollador Frontend', 2800.00, '2023-09-01', 150.00, 1),
('Laura', 'Jiménez Díaz', 'Técnico de Soporte', 1950.00, '2023-11-20', NULL, 4),
('Javier', 'Moreno Torres', 'Arquitecto Cloud', 4100.00, '2019-05-12', 500.00, 2),
('Sofía', 'Álvarez Romero', 'Pentester', 3450.00, '2021-10-05', 300.00, 3),
('Pablo', 'Navarro Gil', 'Técnico de Selección', 2100.00, '2022-07-18', NULL, 5),
('Marta', 'Domínguez Castro', 'Desarrolladora Fullstack', 3350.00, '2020-11-30', 200.00, 1),
('Diego', 'Vázquez Ortiz', 'Técnico de Soporte', 1850.00, '2024-02-01', NULL, 4);
-- ============================================================================
-- BLOQUE A.1: CREACIÓN DE USUARIOS Y CONSULTA DE PRIVILEGIOS
-- ============================================================================

/* 
En DBeaver generas una conexión con el usuario root y ejecutas este bloque.
(También lo puedes hacer desde la línea de comandos de MySQL con el cliente mysql).
*/


-- Limpieza previa por si se reejecuta el script en clase
DROP USER IF EXISTS 'profesor_fp'@'localhost';
DROP USER IF EXISTS 'secretaria_fp'@'localhost';
DROP USER IF EXISTS 'alumno_fp'@'%';
DROP USER IF EXISTS 'admin_centro_fp'@'localhost';

-- Ejercicio A1: Crea un usuario llamado 'profesor_fp' que solo pueda conectarse
-- desde 'localhost' con la contraseña 'ClaveProfe123!'.
CREATE USER 'profesor_fp'@'localhost' IDENTIFIED BY 'ClaveProfe123!';

-- Ejercicio A2: Crea un usuario 'secretaria_fp'@'localhost' con contraseña 'ClaveSecre123!'
-- y otro usuario 'alumno_fp'@'%' (conexión desde cualquier host) con clave 'Alumno123!'.
CREATE USER 'secretaria_fp'@'localhost' IDENTIFIED BY 'ClaveSecre123!';
CREATE USER 'alumno_fp'@'%' IDENTIFIED BY 'Alumno123!';

-- Ejercicio A3: Crea un usuario 'admin_centro_fp'@'localhost' cuya contraseña expire cada 90 días.
CREATE USER 'admin_centro_fp'@'localhost' IDENTIFIED BY 'AdminCentro123!'
PASSWORD EXPIRE INTERVAL 90 DAY;

-- Ejercicio A4: Comprueba los usuarios creados en el servidor y muestra los privilegios
-- iniciales del usuario 'profesor_fp'@'localhost'.
SELECT user, host, account_locked, password_expired FROM mysql.user
WHERE user IN ('profesor_fp', 'secretaria_fp', 'alumno_fp', 'admin_centro_fp');

SHOW GRANTS FOR 'profesor_fp'@'localhost';
SHOW GRANTS FOR 'secretaria_fp'@'localhost';
SHOW GRANTS FOR 'alumno_fp'@'%';
SHOW GRANTS FOR 'admin_centro_fp'@'localhost';

-- ============================================================================
-- BLOQUE A.2: ASIGNACIÓN DE PRIVILEGIOS (GRANT) A DISTINTOS NIVELES
-- ============================================================================

/* 
En DBeaver generas una conexión con el usuario alumno_fp y ejecutas este bloque.
*/
SELECT * FROM departamentos; -- Esto fallará porque el usuario no tiene permisos aún.

SHOW GRANTS FOR 'alumno_fp'@'%'; -- Muestra los privilegios actuales del usuario 'alumno_fp'@'%'.

GRANT SELECT ON fp_empresa_db.* TO 'alumno_fp'@'%'; -- Fallará porque el usuario 'alumno_fp' no tiene permisos suficientes desde la conexión actual. Se debe ejecutar como root o un usuario con privilegios de GRANT OPTION.

-- En MySQL concede permiso de SELECT al usuario alumno_fp sobre la base de datos fp_empresa_db. Esto permitirá al usuario consultar las tablas dentro de esa base de datos.
GRANT SELECT ON fp_empresa_db.* TO 'alumno_fp'@'%';

-- Vuelve a mostrar los privilegios del usuario 'alumno_fp'@'%' para verificar que se le ha concedido el permiso de SELECT.
SHOW GRANTS FOR 'alumno_fp'@'%';

-- Y ahora ya desde la conexión de DBeaver con el usuario 'alumno_fp', puedes ejecutar la consulta:
SELECT * FROM departamentos; -- Esto ahora debería funcionar correctamente, mostrando los datos de la tabla 'departamentos'.




-- ============================================================================
-- BLOQUE B: ASIGNACIÓN DE PRIVILEGIOS (GRANT) A DISTINTOS NIVELES
-- ============================================================================

-- Ejercicio B1 (Nivel Global): Concede permiso de solo lectura (SELECT) sobre TODAS
-- las bases de datos del servidor al usuario 'alumno_fp'@'%'.
GRANT SELECT ON *.* TO 'alumno_fp'@'%';

-- Ejercicio B2 (Nivel Base de Datos): Concede todos los privilegios sobre la base de datos
-- 'fp_empresa_db' al usuario 'admin_centro_fp'@'localhost', permitiéndole además delegar
-- sus permisos a otros usuarios (WITH GRANT OPTION).
GRANT ALL PRIVILEGES ON fp_empresa_db.* TO 'admin_centro_fp'@'localhost' WITH GRANT OPTION;

-- Ejercicio B3 (Nivel Tabla): Concede permisos de consulta (SELECT), inserción (INSERT)
-- y actualización (UPDATE) sobre la tabla 'fp_empresa_db.empleados' a 'secretaria_fp'@'localhost'.
GRANT SELECT, INSERT, UPDATE ON fp_empresa_db.empleados TO 'secretaria_fp'@'localhost';

-- Ejercicio B4 (Nivel Columna): Concede al usuario 'profesor_fp'@'localhost' permiso
-- para ver toda la tabla 'empleados', pero SOLO permiso de modificación (UPDATE)
-- sobre la columna 'comision'.
GRANT SELECT ON fp_empresa_db.empleados TO 'profesor_fp'@'localhost';
GRANT UPDATE (comision) ON fp_empresa_db.empleados TO 'profesor_fp'@'localhost';

-- Verificación de permisos concedidos:
SHOW GRANTS FOR 'profesor_fp'@'localhost';
SHOW GRANTS FOR 'secretaria_fp'@'localhost';


-- ============================================================================
-- BLOQUE C: REVOCACIÓN DE PRIVILEGIOS (REVOKE)
-- ============================================================================

-- Ejercicio C1: Revoca el permiso de inserción (INSERT) sobre la tabla 'empleados'
-- al usuario 'secretaria_fp'@'localhost'.
REVOKE INSERT ON fp_empresa_db.empleados FROM 'secretaria_fp'@'localhost';

-- Ejercicio C2: Revoca el permiso de actualización sobre la columna 'comision'
-- al usuario 'profesor_fp'@'localhost'.
REVOKE UPDATE (comision) ON fp_empresa_db.empleados FROM 'profesor_fp'@'localhost';

-- Ejercicio C3: Revoca el privilegio global SELECT al usuario 'alumno_fp'@'%'.
REVOKE SELECT ON *.* FROM 'alumno_fp'@'%';

-- Ejercicio C4: Revoca TODOS los privilegios y la opción de delegar (GRANT OPTION)
-- al usuario 'admin_centro_fp'@'localhost'.
REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'admin_centro_fp'@'localhost';

-- Verificación tras revocar:
SHOW GRANTS FOR 'secretaria_fp'@'localhost';
SHOW GRANTS FOR 'admin_centro_fp'@'localhost';


-- ============================================================================
-- BLOQUE D: GESTIÓN DE ROLES (CREATE ROLE, GRANT ROLE, SET DEFAULT ROLE)
-- ============================================================================

DROP ROLE IF EXISTS 'rol_docente', 'rol_lectura';

-- Ejercicio D1: Crea dos roles llamados 'rol_docente' y 'rol_lectura'.
CREATE ROLE 'rol_docente', 'rol_lectura';

-- Ejercicio D2: Asigna permiso de SELECT sobre 'fp_empresa_db.*' al 'rol_lectura',
-- y permisos de SELECT, INSERT, UPDATE sobre 'fp_empresa_db.empleados' al 'rol_docente'.
GRANT SELECT ON fp_empresa_db.* TO 'rol_lectura';
GRANT SELECT, INSERT, UPDATE ON fp_empresa_db.empleados TO 'rol_docente';

-- Ejercicio D3: Asigna el 'rol_docente' al usuario 'profesor_fp'@'localhost'
-- y el 'rol_lectura' al usuario 'alumno_fp'@'%'.
GRANT 'rol_docente' TO 'profesor_fp'@'localhost';
GRANT 'rol_lectura' TO 'alumno_fp'@'%';

-- Ejercicio D4: Activa los roles por defecto para ambos usuarios (imprescindible en MySQL
-- para que el rol esté activo nada más iniciar sesión) y comprueba los permisos efectivos.
SET DEFAULT ROLE ALL TO 'profesor_fp'@'localhost';
SET DEFAULT ROLE ALL TO 'alumno_fp'@'%';

SHOW GRANTS FOR 'profesor_fp'@'localhost' USING 'rol_docente';


-- ============================================================================
-- BLOQUE E: MANTENIMIENTO DE SEGURIDAD (BLOQUEO, CLAVES Y BORRADO)
-- ============================================================================

-- Ejercicio E1: Cambia la contraseña del usuario 'secretaria_fp'@'localhost' a 'NuevaClave2026!'.
ALTER USER 'secretaria_fp'@'localhost' IDENTIFIED BY 'NuevaClave2026!';

-- Ejercicio E2: Bloquea temporalmente la cuenta del usuario 'alumno_fp'@'%'
-- (ACCOUNT LOCK) sin eliminar el usuario ni sus permisos.
ALTER USER 'alumno_fp'@'%' ACCOUNT LOCK;

-- Ejercicio E3: Desbloquea la cuenta del usuario 'alumno_fp'@'%' (ACCOUNT UNLOCK).
ALTER USER 'alumno_fp'@'%' ACCOUNT UNLOCK;

-- Ejercicio E4: Elimina definitivamente al usuario 'admin_centro_fp'@'localhost' y el rol 'rol_lectura'.
DROP USER 'admin_centro_fp'@'localhost';
DROP ROLE 'rol_lectura';