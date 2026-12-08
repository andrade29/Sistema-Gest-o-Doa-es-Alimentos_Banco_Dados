-- =====================================================================
-- Consulta 14 - Agregação
-- Enunciado: Calcular o total ofertado por categoria de alimento (ofertas não canceladas), mostrando só categorias com mais de 100 unidades, do maior para o menor total.
-- =====================================================================

USE doacoes_alimentos;

SELECT a.CATEGORIA, SUM(io.QTD_OFERTADA) AS TOTAL_OFERTADO, COUNT(*) AS QTD_ITENS
FROM ITEM_OFERTA io
JOIN LOTE     l ON l.ID_LOTE     = io.ID_LOTE
JOIN ALIMENTO a ON a.ID_ALIMENTO = l.ID_ALIMENTO
JOIN OFERTA   o ON o.ID_OFERTA   = io.ID_OFERTA
WHERE o.STATUS_OFERTA <> 'CANCELADA'
GROUP BY a.CATEGORIA
HAVING SUM(io.QTD_OFERTADA) > 100
ORDER BY TOTAL_OFERTADO DESC;
