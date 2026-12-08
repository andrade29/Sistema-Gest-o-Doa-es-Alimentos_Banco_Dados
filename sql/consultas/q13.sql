-- =====================================================================
-- Consulta 13 - RIGHT JOIN
-- Enunciado: Listar todas as centrais de distribuição com as doações que receberam, incluindo as centrais sem nenhuma doação.
-- =====================================================================

USE doacoes_alimentos;

SELECT c.ID_CENTRAL, c.NOME AS CENTRAL, dc.ID_DOACAO, dc.STATUS_DOACAO
FROM DOACAO dc
RIGHT JOIN CENTRAL c ON c.ID_CENTRAL = dc.ID_CENTRAL
ORDER BY c.ID_CENTRAL, dc.ID_DOACAO;
