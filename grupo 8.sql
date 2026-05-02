CREATE TABLE Planes (
    id_plan SERIAL PRIMARY KEY,
    nombre_plan VARCHAR(50) NOT NULL, -- 'Mensual', 'Anual', 'VIP'
    precio_mensual DECIMAL(10,2) NOT NULL
);

CREATE TABLE Miembros (
    id_miembro SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    fecha_inscripcion DATE DEFAULT CURRENT_DATE,
    id_plan INT REFERENCES Planes(id_plan),
    estado_membresia BOOLEAN DEFAULT TRUE
);

CREATE TABLE Instructores (
    id_instructor SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    especialidad VARCHAR(50) -- 'Yoga', 'Crossfit', 'Pesas'
);

CREATE TABLE Clases (
    id_clase SERIAL PRIMARY KEY,
    nombre_clase VARCHAR(100) NOT NULL,
    id_instructor INT REFERENCES Instructores(id_instructor),
    horario VARCHAR(50)
);

CREATE TABLE Asistencia_Clases (
    id_asistencia SERIAL PRIMARY KEY,
    id_miembro INT REFERENCES Miembros(id_miembro),
    id_clase INT REFERENCES Clases(id_clase),
    fecha_asistencia DATE DEFAULT CURRENT_DATE
);