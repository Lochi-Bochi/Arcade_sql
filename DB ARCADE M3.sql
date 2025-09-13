CREATE DATABASE arcade;

USE arcade;

 

CREATE TABLE clientes(

id_clientes INT PRIMARY KEY IDENTITY(1,1),

nombre_cliente VARCHAR (50)NOT NULL,

documento VARCHAR(50)NOT NULL,

celular VARCHAR(40) NOT NULL,

id_maquinas INT FOREIGN KEY REFERENCES maquinas(id_maquina),

id_juego INT FOREIGN KEY REFERENCES juegos(id_juego),

id_tiempo_juego INT FOREIGN KEY REFERENCES tiempo_juego(id_tiempo_juego)

);

 

CREATE TABLE maquinas(

id_maquina INT PRIMARY KEY IDENTITY(1,1),

tipo_maquina VARCHAR(20)NOT NULL,

nombre_maquina VARCHAR(15) NOT NULL,

);

 

CREATE TABLE juegos (
id_juego INT PRIMARY KEY IDENTITY(1,1),
nombre_juego VARCHAR(20) NOT NULL,
);

CREATE TABLE juego_y_categoria (
id_juego INT FOREIGN KEY REFERENCES juegos(id_juego),
id_categoria INT FOREIGN KEY REFERENCES categorias(id_categoria)
);

CREATE TABLE categorias (
id_categoria INT PRIMARY KEY IDENTITY(1,1),
nombre_categoria VARCHAR(60),
);

 

CREATE TABLE tiempo_juego(
id_tiempo_juego INT PRIMARY KEY IDENTITY(1,1),
tiempo_jugado DECIMAL(5,3) NOT NULL,
costo_jugado DECIMAL(5,3) NOT NULL,
hora_inicio VARCHAR(10),
hora_fin VARCHAR(10),
fecha DATE DEFAULT GETDATE(),
);


INSERT INTO maquinas (tipo_maquina, nombre_maquina) VALUES
('Arcade', 'ArcadeA1'),
('Simulador', 'Sim-01'),
('VR', 'VR-Station1'),
('Pinball', 'Pinball-X'),
('Arcade', 'ArcadeA2'),
('Retro', 'Retro-M1'),
('Arcade', 'ArcadeB1'),
('VR', 'VR-Station2'),
('Simulador', 'Sim-02'),
('Retro', 'Retro-M2');



INSERT INTO juegos (nombre_juego) VALUES
('PacMan'),
('SpeedRace'),
('GalaxyBattle'),
('PinballDeluxe'),
('SpaceInvaders'),
('DonkeyKong'),
('GalagaWar'),
('EscapeRoomVR'),
('FlightSimX'),
('MarioWorld');

INSERT INTO categorias (nombre_categoria) VALUES
('Arcade'),
('Simulación'),
('Realidad Virtual'),
('Retro'),
('Carreras'),
('Disparos'),
('Clásicos'),
('Puzzle'),
('Aventura'),
('Acción');

INSERT INTO juego_y_categoria (id_juego, id_categoria) VALUES
(1, 1),  -- PacMan - Arcade
(2, 5),  -- SpeedRace - Carreras
(3, 6),  -- GalaxyBattle - Disparos
(4, 1),  -- PinballDeluxe - Arcade
(5, 1),  -- SpaceInvaders - Arcade
(6, 4),  -- DonkeyKong - Retro
(7, 6),  -- GalagaWar - Disparos
(8, 3),  -- EscapeRoomVR - VR
(9, 2),  -- FlightSimX - Simulación
(10, 9); -- MarioWorld - Aventura

INSERT INTO tiempo_juego (tiempo_jugado, costo_jugado, hora_inicio, hora_fin, fecha) VALUES
(15.000, 3.000, '10:00', '10:15', '2025-09-01'),
(30.000, 6.000, '11:00', '11:30', '2025-09-02'),
(20.000, 4.000, '12:00', '12:20', '2025-09-03'),
(45.000, 9.000, '13:00', '13:45', '2025-09-04'),
(10.000, 2.000, '14:00', '14:10', '2025-09-05'),
(25.000, 5.000, '15:00', '15:25', '2025-09-06'),
(35.000, 7.000, '16:00', '16:35', '2025-09-07'),
(50.000, 10.000, '17:00', '17:50', '2025-09-08'),
(40.000, 8.000, '18:00', '18:40', '2025-09-09'),
(60.000, 12.000, '19:00', '20:00', '2025-09-10');

INSERT INTO clientes (nombre_cliente, documento, celular, id_maquinas, id_juego, id_tiempo_juego) VALUES
('Carlos Perez', '12345678A', '987654321', 1, 1, 1),
('Lucía Gómez', '23456789B', '987654322', 2, 2, 2),
('Andrés Ruiz', '34567890C', '987654323', 3, 3, 3),
('María León', '45678901D', '987654324', 4, 4, 4),
('Jorge Soto', '56789012E', '987654325', 5, 5, 5),
('Ana Díaz', '67890123F', '987654326', 6, 6, 6),
('Pedro Ramírez', '78901234G', '987654327', 7, 7, 7),
('Laura Fernández', '89012345H', '987654328', 8, 8, 8),
('Diego Torres', '90123456I', '987654329', 9, 9, 9),
('Sofía Rivas', '01234567J', '987654330', 10, 10, 10);

 

SELECT* FROM clientes;

SELECT* FROM maquinas;

SELECT* FROM juegos;

SELECT* FROM tiempo_juego;
SELECT* FROM categorias;

 

SELECT cl.nombre_cliente, cl.documento, cl.celular, mc.nombre_maquina, mc.tipo_maquina, jg.nombre_juego, ct.nombre_categoria, tj.costo_jugado, tj.tiempo_jugado, tj.fecha, tj.hora_inicio, tj.hora_fin
FROM clientes cl
INNER JOIN maquinas mc
ON cl.id_maquinas = mc.id_maquina
INNER JOIN juegos jg
ON cl.id_juego = jg.id_juego
INNER JOIN juego_y_categoria jc
ON jc.id_juego = jg.id_juego
INNER JOIN categorias ct
ON ct.id_categoria = jc.id_categoria
INNER JOIN tiempo_juego tj
ON cl.id_tiempo_juego = tj.id_tiempo_juego;

 

UPDATE juegos

SET nombre_juego = 'HORIZON'

WHERE nombre_juego = 'SpaceInv'

SELECT * FROM juegos;

 

 

ALTER TABLE maquinas

ALTER COLUMN nombre_maquina VARCHAR(50) NOT NULL;

 

ALTER TABLE maquinas

ADD costo_maquina INT;

 

ALTER TABLE maquinas

ALTER COLUMN costo_maquina INT NOT NULL;

 

UPDATE maquinas

SET costo_maquina = 300000

WHERE costo_maquina IS NULL

SELECT * FROM MAQUINAS;

 

 

INSERT INTO maquinas (tipo_maquina, nombre_maquina, costo_maquina) VALUES

('Consola', 'PS4', 2000000);

 


DELETE

FROM MAQUINAS

WHERE id_maquina = 11;



CREATE PROCEDURE insertjuego
(     @nombrejuego VARCHAR(50)
)

AS
BEGIN 
      INSERT INTO juegos (nombre_juego) VALUES
      (@nombrejuego);
      SELECT * FROM juegos;
END

EXECUTE insertjuego 'SEKIRO';




CREATE PROCEDURE updatejuego
(     @idjuego VARCHAR(50),
      @nombrejuego VARCHAR(60)
)

AS
BEGIN
      UPDATE juegos
      SET nombre_juego = @nombrejuego

      WHERE id_juego = @idjuego;

      SELECT * FROM juegos;
END


EXECUTE updatejuego 3, 'Fortnite'
