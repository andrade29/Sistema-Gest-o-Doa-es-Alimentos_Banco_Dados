USE doacoes_alimentos;

-- ENCERRADA  = doação já retirada
-- RESERVADA  = doação confirmada, aguardando retirada
-- DISPONIVEL = sem doação ativa (algumas voltaram a ficar disponíveis após cancelamento)
-- CANCELADA  = cancelada pelo doador
INSERT INTO OFERTA (ID_OFERTA, DATA_CADASTRO, STATUS_OFERTA, ID_DOADOR) VALUES
(1,  '2026-11-03', 'ENCERRADA',  1),
(2,  '2026-11-10', 'ENCERRADA',  3),
(3,  '2026-11-18', 'RESERVADA',  2),
(4,  '2026-11-22', 'RESERVADA',  5),
(5,  '2026-11-25', 'CANCELADA',  4),
(6,  '2026-11-28', 'DISPONIVEL', 6),
(7,  '2026-12-01', 'DISPONIVEL', 7),
(8,  '2026-12-02', 'RESERVADA',  1),
(9,  '2026-12-03', 'DISPONIVEL', 9),
(10, '2026-12-04', 'ENCERRADA',  8),
(11, '2026-12-05', 'RESERVADA',  3),
(12, '2026-12-05', 'DISPONIVEL', 5);