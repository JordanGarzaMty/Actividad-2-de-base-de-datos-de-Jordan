-- Para id_gerente en departamentos
SET @fk_name := (
    SELECT CONSTRAINT_NAME 
    FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE 
    WHERE TABLE_SCHEMA = 'empleados' 
      AND TABLE_NAME = 'departamentos' 
      AND COLUMN_NAME = 'id_gerente'
);
SET @sql := CONCAT('ALTER TABLE departamentos DROP FOREIGN KEY ', @fk_name);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Para id_jefe en empleados
SET @fk_name := (
    SELECT CONSTRAINT_NAME 
    FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE 
    WHERE TABLE_SCHEMA = 'empleados' 
      AND TABLE_NAME = 'empleados' 
      AND COLUMN_NAME = 'id_jefe'
);
SET @sql := CONCAT('ALTER TABLE empleados DROP FOREIGN KEY ', @fk_name);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Para id_evaluador en evaluaciones
SET @fk_name := (
    SELECT CONSTRAINT_NAME 
    FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE 
    WHERE TABLE_SCHEMA = 'empleados' 
      AND TABLE_NAME = 'evaluaciones' 
      AND COLUMN_NAME = 'id_evaluador'
);
SET @sql := CONCAT('ALTER TABLE evaluaciones DROP FOREIGN KEY ', @fk_name);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Para id_aprobador en vacaciones
SET @fk_name := (
    SELECT CONSTRAINT_NAME 
    FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE 
    WHERE TABLE_SCHEMA = 'empleados' 
      AND TABLE_NAME = 'vacaciones' 
      AND COLUMN_NAME = 'id_aprobador'
);
SET @sql := CONCAT('ALTER TABLE vacaciones DROP FOREIGN KEY ', @fk_name);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
