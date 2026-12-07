USE doacoes_alimentos;
-- RETIRADA:   doações 1, 2 e 11 (retirada integral, dentro do prazo)
-- CONFIRMADA: doações 3, 4, 6 e 7 (a 4 está com o prazo vencido e ainda não foi retirada)
-- CANCELADA:  doações 5, 8, 9 e 10
-- A central da doação é a central à qual a instituição está vinculada
INSERT INTO DOACAO (ID_DOACAO, DATA_RECEBIMENTO, STATUS_DOACAO, DATA_LIMITE, DATA_RETIRADA, ID_CENTRAL, ID_OFERTA, ID_INSTITUICAO) VALUES
(1,  '2026-11-04', 'RETIRADA',   '2026-11-08', '2026-11-06', 1, 1,  1),
(2,  '2026-11-11', 'RETIRADA',   '2026-11-15', '2026-11-14', 3, 2,  4),
(3,  '2026-12-01', 'CONFIRMADA', '2026-12-08', NULL,         2, 3,  2),
(4,  '2026-11-23', 'CONFIRMADA', '2026-11-27', NULL,         3, 4,  5),
(5,  '2026-11-26', 'CANCELADA',  '2026-11-30', NULL,         4, 5,  6),
(6,  '2026-12-03', 'CONFIRMADA', '2026-12-07', NULL,         1, 8,  3),
(7,  '2026-12-05', 'CONFIRMADA', '2026-12-09', NULL,         2, 11, 9),
(8,  '2026-11-29', 'CANCELADA',  '2026-12-03', NULL,         4, 6,  7),
(9,  '2026-12-02', 'CANCELADA',  '2026-12-05', NULL,         6, 7,  10),
(10, '2026-11-10', 'CANCELADA',  '2026-11-12', NULL,         5, 2,  8),
(11, '2026-12-04', 'RETIRADA',   '2026-12-06', '2026-12-05', 5, 10, 8);