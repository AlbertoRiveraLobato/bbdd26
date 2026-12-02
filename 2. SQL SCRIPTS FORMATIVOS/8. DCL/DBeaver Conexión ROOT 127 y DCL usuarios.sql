-- 1. Vemos exactamente qué usuarios tienes ahora mismo (para detectar conflictos)
SELECT User, Host, plugin, account_locked FROM mysql.user WHERE User IN ('alumno_daw', 'admin_asir', '');

-- 2. Borramos todas las variantes posibles
DROP USER IF EXISTS 'alumno_daw'@'localhost', 'alumno_daw'@'127.0.0.1', 'alumno_daw'@'%';
DROP USER IF EXISTS 'admin_asir'@'localhost', 'admin_asir'@'127.0.0.1', 'admin_asir'@'%';
DROP USER IF EXISTS 'alumno'@'localhost', 'alumno'@'%';
FLUSH PRIVILEGES;

SELECT User, Host, plugin FROM mysql.user WHERE User LIKE '%alumno%';

-- 3. Creamos explícitamente TANTO 'localhost' COMO '%' para alumno_daw
CREATE USER IF NOT EXISTS 'alumno'@'localhost' IDENTIFIED BY '1234';

-- 4. Asignamos permisos: lectura en toda la BD, e inserción solo en 'empleados'
GRANT SELECT ON fp_empresa_db.* TO 'alumno'@'localhost';
GRANT INSERT ON fp_empresa_db.empleados TO 'alumno'@'localhost';

-- 5. Verificamos los permisos asignados
FLUSH PRIVILEGES;
SHOW GRANTS FOR 'alumno'@'localhost';