INSERT INTO clientes (nombre, direccion, telefono)
VALUES ('Sofía Martínez', 'La Florida, Calle Central 890', '+56 912345676'),
('Diego Herrera', 'Puente Alto, Pasaje Los Robles 456', '+56 912345677'),
('Camila Rojas', 'Valparaíso, Avenida Argentina 234', '+56 912345678'),
('Andrés Fuentes', 'Concepción, Calle Lomas 321', '+56 912345679'),
('Paula Castro', 'Antofagasta, Avenida del Mar 654', '+56 912345680');
SELECT*
FROM clientes;


INSERT INTO pedidos (fecha, total, clientes_id)
VALUES('2025-09-01', 350000.75, 1),
('2025-09-03', 120000.50, 2),
('2025-09-05', 45000.99, 3),
('2025-09-08', 78000.25, 4),
('2025-09-10', 220000.10, 5),
('2025-09-12', 150000.55, 4),
('2025-09-14', 89000.30, 5),
('2025-09-15', 132500.80, 2),
('2025-09-17', 67000.45, 2),
('2025-09-18', 245000.60, 5);
SELECT*
FROM pedidos;


SELECT *
FROM pedidos
WHERE clientes_id = 5;


SELECT 
    c.nombre,
    SUM(p.total) AS total_pedidos
FROM clientes c
JOIN pedidos p ON c.id = p.clientes_id
GROUP BY c.id, c.nombre;


DELETE FROM pedidos
WHERE clientes_id = 3;


DELETE FROM clientes
WHERE id = 3;


SELECT 
    c.nombre,
    COUNT(p.id) AS total_pedidos
FROM clientes c
JOIN pedidos p ON c.id = p.clientes_id
GROUP BY c.id, c.nombre
ORDER BY total_pedidos DESC
LIMIT 3;








