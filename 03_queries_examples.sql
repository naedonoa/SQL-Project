-- 03_queries_examples.sql
USE edutrack;
-- 1) Asistencia promedio por institución (vista ya creada)
SELECT * FROM v_asistencia_promedio_por_institucion ORDER BY porcentaje_asistencia DESC;