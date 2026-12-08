-- =====================================================================
-- Consulta 18 - Agregação
-- Enunciado: Calcular o saldo ainda não ofertado de cada lote (quantidade total menos o ofertado em ofertas não canceladas), mostrando só lotes com saldo maior que zero, do maior para o menor saldo.
-- =====================================================================

USE doacoes_alimentos;

SELECT l.ID_LOTE, a.NOME AS ALIMENTO, l.QTD_TOTAL,
       SUM(io.QTD_OFERTADA) AS QTD_OFERTADA,
       l.QTD_TOTAL - SUM(io.QTD_OFERTADA) AS SALDO
FROM LOTE l
JOIN ALIMENTO    a  ON a.ID_ALIMENTO = l.ID_ALIMENTO
JOIN ITEM_OFERTA io ON io.ID_LOTE    = l.ID_LOTE
JOIN OFERTA      o  ON o.ID_OFERTA   = io.ID_OFERTA
WHERE o.STATUS_OFERTA <> 'CANCELADA'
GROUP BY l.ID_LOTE, a.NOME, l.QTD_TOTAL
HAVING l.QTD_TOTAL - SUM(io.QTD_OFERTADA) > 0
ORDER BY SALDO DESC;
