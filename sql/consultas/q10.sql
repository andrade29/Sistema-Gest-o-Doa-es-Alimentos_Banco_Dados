-- =====================================================================
-- Consulta 10 - Junção
-- Enunciado: Listar os abrigos e asilos com a central de distribuição a que estão vinculados e o telefone da central.
-- =====================================================================

USE doacoes_alimentos;

SELECT i.NOME AS INSTITUICAO, i.TIPO, c.NOME AS CENTRAL, c.TELEFONE AS TELEFONE_CENTRAL
FROM INSTITUICAO i
JOIN CENTRAL c ON c.ID_CENTRAL = i.ID_CENTRAL
WHERE i.TIPO IN ('ABRIGO', 'ASILO')
ORDER BY i.TIPO, i.NOME;
