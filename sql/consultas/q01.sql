-- =====================================================================
-- Consulta 01 - Junção
-- Enunciado: Listar as ofertas disponíveis com o nome e o tipo do doador, da mais antiga para a mais recente.
-- =====================================================================

USE doacoes_alimentos;

SELECT o.ID_OFERTA, o.DATA_CADASTRO, d.NOME AS DOADOR, d.TIPO
FROM OFERTA o
JOIN DOADOR d ON d.ID_DOADOR = o.ID_DOADOR
WHERE o.STATUS_OFERTA = 'DISPONIVEL'
ORDER BY o.DATA_CADASTRO;
