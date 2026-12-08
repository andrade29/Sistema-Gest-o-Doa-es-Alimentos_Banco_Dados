-- =====================================================================
-- Consulta 15 - Agregação
-- Enunciado: Para os doadores com pelo menos 2 ofertas, mostrar o número de ofertas e o total ofertado, do maior para o menor total.
-- =====================================================================

USE doacoes_alimentos;

SELECT d.NOME AS DOADOR, COUNT(DISTINCT o.ID_OFERTA) AS NUM_OFERTAS,
       SUM(io.QTD_OFERTADA) AS TOTAL_OFERTADO
FROM DOADOR d
JOIN OFERTA      o  ON o.ID_DOADOR  = d.ID_DOADOR
JOIN ITEM_OFERTA io ON io.ID_OFERTA = o.ID_OFERTA
GROUP BY d.ID_DOADOR, d.NOME
HAVING COUNT(DISTINCT o.ID_OFERTA) >= 2
ORDER BY TOTAL_OFERTADO DESC;
