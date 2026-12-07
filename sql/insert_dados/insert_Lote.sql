USE doacoes_alimentos;

-- O mesmo alimento pode ter lotes com validades diferentes (ex.: leite, lotes 5 e 6)
-- Lote 13: vencido (validade 30/11/2026) -> não pode ser ofertado
-- Lote 14: impróprio para consumo (embalagem danificada) -> não pode ser ofertado
-- Hortifrúti não tem data de fabricação (NULL)
INSERT INTO LOTE (ID_LOTE, QTD_TOTAL, DATA_FABRICACAO, DATA_VALIDADE, APTO_CONSUMO, ID_ALIMENTO) VALUES
(1,  200.00, '2026-09-01', '2027-09-01', TRUE,  1),
(2,  150.00, '2026-08-15', '2027-02-15', TRUE,  2),
(3,   80.00, '2026-07-10', '2027-01-10', TRUE,  3),
(4,   60.00, '2026-06-01', '2027-06-01', TRUE,  4),
(5,  120.00, '2026-10-20', '2027-01-20', TRUE,  5),
(6,   90.00, '2026-11-01', '2027-02-01', TRUE,  5),
(7,   50.00, '2026-11-28', '2026-12-12', TRUE,  6),
(8,   25.00, '2026-11-20', '2026-12-20', TRUE,  7),
(9,   40.00, '2026-12-01', '2026-12-10', TRUE,  8),
(10, 100.00, NULL,         '2026-12-14', TRUE,  9),
(11,  70.00, NULL,         '2026-12-13', TRUE,  10),
(12,  60.00, '2026-11-15', '2027-02-15', TRUE,  11),
(13,  30.00, '2026-11-10', '2026-11-30', TRUE,  6),
(14,  45.00, '2026-08-01', '2027-08-01', FALSE, 1),
(15, 110.00, '2026-10-01', '2027-04-01', TRUE,  2),
(16, 100.00, '2026-09-20', '2027-03-20', TRUE,  3),
(17,  80.00, '2026-07-01', '2027-07-01', TRUE,  4),
(18, 150.00, '2026-10-05', '2027-10-05', TRUE,  1),
(19,  40.00, NULL,         '2026-12-08', TRUE,  10);