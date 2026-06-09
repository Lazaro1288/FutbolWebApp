-- Ejercicio_null_y_validacion
-- Cambios de datos para probar relaciones con NULL y validacion de nacionalidad

-- 1. Tipo de validacion para nacionalidades
INSERT INTO codetype (Type, Description, Comment)
VALUES ('NACIONALID', 'Nacionalidad de jugador', 'Valores permitidos para el combo de jugadores')
ON DUPLICATE KEY UPDATE
    Description = VALUES(Description),
    Comment = VALUES(Comment);

DELETE FROM codemast
WHERE Type = 'NACIONALID';

INSERT INTO codemast (Type, Code, Description)
VALUES
    ('NACIONALID', 'Argentino', 'Argentino'),
    ('NACIONALID', 'Brasileño', 'Brasileño'),
    ('NACIONALID', 'Español', 'Español'),
    ('NACIONALID', 'Francés', 'Francés'),
    ('NACIONALID', 'Inglés', 'Inglés');

-- 2. Ajuste de datos de jugador para que pasen la validacion
UPDATE jugador
SET Nacionalidad = 'Argentino'
WHERE Nacionalidad = 'Argentina';

UPDATE jugador
SET Nacionalidad = NULL
WHERE Nacionalidad NOT IN ('Argentino', 'Brasileño', 'Español', 'Francés', 'Inglés');

-- 3. Ejemplos de registros sin equipo
UPDATE jugador
SET EquipoID = NULL
WHERE ID = 63;

UPDATE entrenador
SET EquipoID = NULL
WHERE ID = 7;

-- 4. Consultas de comprobacion
SELECT ID, Nombre, Apellido, Nacionalidad, EquipoID
FROM jugador
WHERE EquipoID IS NULL;

SELECT ID, Nombre, Apellido, Nacionalidad, EquipoID
FROM entrenador
WHERE EquipoID IS NULL;

SELECT Type, Code, Description
FROM codemast
WHERE Type = 'NACIONALID'
ORDER BY Code;
