-- =====================================================================
-- Consulta 12 - LEFT JOIN
-- Enunciado: Encontrar os alimentos do catálogo que não têm nenhum lote cadastrado (e, portanto, não podem ser ofertados).
-- =====================================================================

USE doacoes_alimentos;

SELECT a.ID_ALIMENTO, a.NOME AS ALIMENTO, a.CATEGORIA
FROM ALIMENTO a
LEFT JOIN LOTE l ON l.ID_ALIMENTO = a.ID_ALIMENTO
WHERE l.ID_LOTE IS NULL;
