-- =====================================================================
-- Consulta 02 - Junção
-- Enunciado: Mostrar os itens das ofertas disponíveis: alimento, quantidade ofertada, unidade e validade do lote.
-- =====================================================================

USE doacoes_alimentos;

SELECT o.ID_OFERTA, a.NOME AS ALIMENTO, io.QTD_OFERTADA, a.UNIDADE,
       l.ID_LOTE, l.DATA_VALIDADE
FROM ITEM_OFERTA io
JOIN OFERTA   o ON o.ID_OFERTA   = io.ID_OFERTA
JOIN LOTE     l ON l.ID_LOTE     = io.ID_LOTE
JOIN ALIMENTO a ON a.ID_ALIMENTO = l.ID_ALIMENTO
WHERE o.STATUS_OFERTA = 'DISPONIVEL'
ORDER BY o.ID_OFERTA, a.NOME;
