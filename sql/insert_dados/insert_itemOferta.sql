USE doacoes_alimentos;

-- Cada item aponta para um lote; a soma ofertada de um lote não passa de QTD_TOTAL
-- (ex.: lote 1 = 200 kg; ofertados 80 + 60 = 140 kg)
INSERT INTO ITEM_OFERTA (ID_ITEM_OFERTA, QTD_OFERTADA, ID_OFERTA, ID_LOTE) VALUES
(1,   80.00, 1,  1),
(2,   20.00, 1,  4),
(3,   60.00, 2,  2),
(4,   40.00, 2,  3),
(5,   50.00, 3,  5),
(6,   10.00, 3,  8),
(7,   50.00, 4,  15),
(8,   40.00, 4,  16),
(9,   30.00, 5,  19),
(10,  50.00, 6,  17),
(11, 100.00, 6,  18),
(12,  40.00, 7,  12),
(13,  60.00, 8,  6),
(14,  30.00, 8,  7),
(15,  60.00, 8,  1),
(16,  70.00, 9,  10),
(17,  50.00, 9,  11),
(18,  25.00, 10, 9),
(19,  50.00, 11, 2),
(20,  30.00, 11, 3),
(21,  40.00, 12, 15),
(22,  50.00, 12, 16);