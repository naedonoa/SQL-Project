-- 02_insert_data.sql
USE edutrack;
-- Insertar instituciones de ejemplo
INSERT INTO instituciones (nombre, region, tipo, nivel, capacidad_estimada) VALUES
('Escuela N°1 - Los Álamos', 'Región Metropolitana', 'publica', 'primaria', 500),
('Colegio San Martín', 'Valparaíso', 'privada', 'secundaria', 400),
('Liceo Técnico Industrial', 'Biobío', 'publica', 'secundaria', 800),
('Instituto del Norte', 'Antofagasta', 'privada', 'media', 300),
('Centro Educativo La Esperanza', 'La Araucanía', 'publica', 'primaria', 250);
-- Insertar docentes de ejemplo
INSERT INTO docentes (nombre, apellido, id_institucion, especialidad, email) VALUES
('María','González',1,'Matemáticas','mgonzalez@esc1.cl'),
('Jorge','Pérez',1,'Lenguaje','jperez@esc1.cl'),
('Ana','Ríos',2,'Ciencias','arios@smartin.cl'),
('Luis','Vargas',3,'Taller','lvargas@lti.cl'),
('Carla','Soto',4,'Inglés','csoto@instnorte.cl'),
('Pablo','Ruiz',5,'Historia','pruiz@esperanza.cl');