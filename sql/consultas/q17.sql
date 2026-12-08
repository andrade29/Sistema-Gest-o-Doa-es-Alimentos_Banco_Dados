-- =====================================================================
-- Consulta 17 - Agregação
-- Enunciado: Para as centrais com pelo menos 2 doações, contar o total de doações, quantas foram retiradas e quantas foram canceladas, ordenando pelo total.
-- =====================================================================

USE doacoes_alimentos;

SELECT c.NOME AS CENTRAL, COUNT(*) AS TOTAL_DOACOES,
       SUM(CASE WHEN dc.STATUS_DOACAO = 'RETIRADA'  THEN 1 ELSE 0 END) AS RETIRADAS,
       SUM(CASE WHEN dc.STATUS_DOACAO = 'CANCELADA' THEN 1 ELSE 0 END) AS CANCELADAS
FROM CENTRAL c
JOIN DOACAO dc ON dc.ID_CENTRAL = c.ID_CENTRAL
GROUP BY c.ID_CENTRAL, c.NOME
HAVING COUNT(*) >= 2
ORDER BY TOTAL_DOACOES DESC, c.NOME;
