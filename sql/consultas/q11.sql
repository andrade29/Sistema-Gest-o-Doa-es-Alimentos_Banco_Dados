-- =====================================================================
-- Consulta 11 - LEFT JOIN
-- Enunciado: Listar todos os doadores com suas ofertas, incluindo os doadores que ainda não cadastraram nenhuma oferta.
-- =====================================================================

USE doacoes_alimentos;

SELECT d.ID_DOADOR, d.NOME AS DOADOR, o.ID_OFERTA, o.DATA_CADASTRO, o.STATUS_OFERTA
FROM DOADOR d
LEFT JOIN OFERTA o ON o.ID_DOADOR = d.ID_DOADOR
ORDER BY d.ID_DOADOR, o.ID_OFERTA;
