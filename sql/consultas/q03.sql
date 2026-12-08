-- =====================================================================
-- Consulta 03 - Junção
-- Enunciado: Listar os lotes em ofertas disponíveis ou reservadas que vencem até 15/12/2026, com o doador e o alimento, para priorizar a retirada.
-- =====================================================================

USE doacoes_alimentos;

SELECT l.ID_LOTE, a.NOME AS ALIMENTO, l.DATA_VALIDADE, io.QTD_OFERTADA,
       d.NOME AS DOADOR, o.STATUS_OFERTA
FROM LOTE l
JOIN ALIMENTO    a  ON a.ID_ALIMENTO = l.ID_ALIMENTO
JOIN ITEM_OFERTA io ON io.ID_LOTE    = l.ID_LOTE
JOIN OFERTA      o  ON o.ID_OFERTA   = io.ID_OFERTA
JOIN DOADOR      d  ON d.ID_DOADOR   = o.ID_DOADOR
WHERE o.STATUS_OFERTA IN ('DISPONIVEL', 'RESERVADA')
  AND l.DATA_VALIDADE <= '2026-12-15'
ORDER BY l.DATA_VALIDADE;
