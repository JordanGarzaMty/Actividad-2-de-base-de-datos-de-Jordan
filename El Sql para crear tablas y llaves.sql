USE empleados;

-- Crear puestos primero
CREATE TABLE puestos (
    id_puesto INT AUTO_INCREMENT PRIMARY KEY,
    nombre_puesto VARCHAR(100) NOT NULL,
    descripcion TEXT,
    salario_minimo DECIMAL(10,2),
    salario_maximo DECIMAL(10,2),
    nivel VARCHAR(50),
    area_funcional VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Crear departamentos sin fk a empleados
CREATE TABLE departamentos (
    id_departamento INT AUTO_INCREMENT PRIMARY KEY,
    nombre_departamento VARCHAR(100) NOT NULL,
    descripcion TEXT,
    presupuesto DECIMAL(15,2) DEFAULT 0.00,
    id_gerente INT, -- FK se agregará después
    ubicacion VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Crear empleados, ahora sí podemos poner fk a departamentos
CREATE TABLE empleados (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    numero_empleado VARCHAR(10) NOT NULL UNIQUE,
    nombre VARCHAR(50) NOT NULL,
    apellido_paterno VARCHAR(50) NOT NULL,
    apellido_materno VARCHAR(50),
    email VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(20),
    fecha_nacimiento DATE,
    genero CHAR(1),
    direccion VARCHAR(150),
    fecha_ingreso DATE,
    estatus VARCHAR(20),
    id_departamento INT,
    id_puesto INT,
    id_jefe INT,
    salario_base DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (id_departamento) REFERENCES departamentos(id_departamento),
    FOREIGN KEY (id_puesto) REFERENCES puestos(id_puesto),
    FOREIGN KEY (id_jefe) REFERENCES empleados(id_empleado)
);

-- Luego agregamos la FK de id_gerente
ALTER TABLE departamentos
ADD CONSTRAINT fk_gerente
FOREIGN KEY (id_gerente) REFERENCES empleados(id_empleado);


-- Tabla NOMINA
CREATE TABLE nomina (
    id_nomina INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT,
    periodo_ano INT,
    periodo_mes INT,
    salario_base DECIMAL(10,2),
    horas_extra DECIMAL(10,2),
    bonos DECIMAL(10,2),
    comisiones DECIMAL(10,2),
    deducciones_fiscales DECIMAL(10,2),
    salario_neto DECIMAL(10,2),
    fecha_pago DATE,
    estatus_pago VARCHAR(20),
    FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado)
);

-- Tabla EVALUACIONES
CREATE TABLE evaluaciones (
    id_evaluacion INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT,
    id_evaluador INT,
    fecha_evaluacion DATE,
    periodo_ano INT,
    puntuacion_total DECIMAL(5,2),
    comentarios TEXT,
    objetivos_cumplidos TEXT,
    areas_mejora TEXT,
    recomendaciones TEXT,
    FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado),
    FOREIGN KEY (id_evaluador) REFERENCES empleados(id_empleado)
);

-- Tabla CAPACITACIONES
CREATE TABLE capacitaciones (
    id_capacitacion INT AUTO_INCREMENT PRIMARY KEY,
    nombre_curso VARCHAR(100),
    descripcion TEXT,
    proveedor VARCHAR(100),
    duracion_horas INT,
    fecha_inicio DATE,
    modalidad VARCHAR(50),
    estatus VARCHAR(20)
);

-- Tabla EMPLEADO_CAPACITACIONES
CREATE TABLE empleado_capacitaciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT,
    id_capacitacion INT,
    fecha_inscripcion DATE,
    estatus_participacion VARCHAR(20),
    calificacion DECIMAL(5,2),
    FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado),
    FOREIGN KEY (id_capacitacion) REFERENCES capacitaciones(id_capacitacion)
);

-- Tabla VACACIONES
CREATE TABLE vacaciones (
    id_vacacion INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT,
    fecha_inicio DATE,
    fecha_fin DATE,
    dias_solicitados INT,
    motivo TEXT,
    estatus VARCHAR(20),
    id_aprobador INT,
    FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado),
    FOREIGN KEY (id_aprobador) REFERENCES empleados(id_empleado)
);

-- Tabla ASISTENCIAS
CREATE TABLE asistencias (
    id_asistencia INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT,
    fecha DATE,
    hora_entrada TIME,
    hora_salida TIME,
    minutos_tarde INT,
    observaciones TEXT,
    FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado)
);
