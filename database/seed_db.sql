USE paquexpress_db;

-- =============================================
-- PAQUETES PARA EL USUARIO ID 1 (Agente 1)
-- =============================================
INSERT INTO packages (tracking_number, address, customer_name, latitude, longitude, status, assigned_to) VALUES 
('PQ-USR1-001', 'Av. Paseo de la Reforma 505, CDMX', 'Torre Mayor', 19.4243, -99.1754, 'PENDING', 1),
('PQ-USR1-002', 'Eje Central Lázaro Cárdenas 42, CDMX', 'Torre Latinoamericana', 19.4339, -99.1406, 'PENDING', 1),
('PQ-USR1-003', 'Calle Moneda 13, Centro, CDMX', 'Palacio Nacional', 19.4326, -99.1316, 'PENDING', 1),
('PQ-USR1-004', 'Av. Insurgentes Sur 3000, CDMX', 'Ciudad Universitaria', 19.3323, -99.1873, 'PENDING', 1),
('PQ-USR1-005', 'Periférico Sur 4121, CDMX', 'TV Azteca', 19.3032, -99.2057, 'PENDING', 1),
('PQ-USR1-006', 'Calz. de Tlalpan 3465, CDMX', 'Estadio Azteca', 19.3029, -99.1505, 'PENDING', 1),
('PQ-USR1-007', 'Viaducto Río Becerra 27, CDMX', 'WTC México', 19.3938, -99.1738, 'PENDING', 1),
('PQ-USR1-008', 'Campos Elíseos 218, Polanco, CDMX', 'Hotel Intercontinental', 19.4262, -99.1937, 'PENDING', 1),
('PQ-USR1-009', 'Av. Río Churubusco 601, CDMX', 'Cineteca Nacional', 19.3596, -99.1627, 'PENDING', 1),
('PQ-USR1-010', 'Plaza de la Constitución S/N, CDMX', 'Zócalo Capitalino', 19.4326, -99.1332, 'PENDING', 1);

-- =============================================
-- PAQUETES PARA EL USUARIO ID 2 (Agente 2)
-- =============================================
INSERT INTO packages (tracking_number, address, customer_name, latitude, longitude, status, assigned_to) VALUES 
('PQ-USR2-001', 'Av. Vallarta 2440, Guadalajara', 'Arcos Vallarta', 20.6738, -103.3831, 'PENDING', 2),
('PQ-USR2-002', 'Calle 2 Sur 702, Puebla', 'Museo Amparo', 19.0414, -98.2036, 'PENDING', 2),
('PQ-USR2-003', 'Blvd. Kukulcan Km 12.5, Cancún', 'La Isla Shopping', 21.1122, -86.7618, 'PENDING', 2),
('PQ-USR2-004', 'Paseo Santa Lucía, Monterrey', 'Paseo Santa Lucía', 25.6713, -100.3087, 'PENDING', 2),
('PQ-USR2-005', 'Calle 60 x 57, Mérida', 'Teatro Peón Contreras', 20.9688, -89.6231, 'PENDING', 2),
('PQ-USR2-006', 'Costera Miguel Alemán, Acapulco', 'Playa Condesa', 16.8559, -99.8763, 'PENDING', 2),
('PQ-USR2-007', 'Panorámica del Fortín, Oaxaca', 'Auditorio Guelaguetza', 17.0673, -96.7289, 'PENDING', 2),
('PQ-USR2-008', 'Calle Hidalgo, San Miguel de Allende', 'Parroquia San Miguel', 20.9142, -100.7437, 'PENDING', 2),
('PQ-USR2-009', 'Malecón de Puerto Vallarta, Jalisco', 'El Caballito', 20.6075, -105.2356, 'PENDING', 2),
('PQ-USR2-010', 'Av. 5 de Febrero, Querétaro', 'Acueducto de Querétaro', 20.5933, -100.3745, 'PENDING', 2);