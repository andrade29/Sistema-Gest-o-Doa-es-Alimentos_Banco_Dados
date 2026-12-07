-- =====================================================================
-- Sistema de Gestão de Doações de Alimentos - ICT/UNIFESP
-- SGBD: MariaDB | 04_oferta.sql - cria a tabela OFERTA
-- =====================================================================

USE doacoes_alimentos;

-- ---------------------------------------------------------------------
-- OFERTA: cadastrada por um doador
-- ---------------------------------------------------------------------
CREATE TABLE OFERTA (
    ID_OFERTA     INT         NOT NULL AUTO_INCREMENT,
    DATA_CADASTRO DATE        NOT NULL,
    STATUS_OFERTA VARCHAR(15) NOT NULL DEFAULT 'DISPONIVEL',
    ID_DOADOR     INT         NOT NULL,
    CONSTRAINT PK_OFERTA        PRIMARY KEY (ID_OFERTA),
    CONSTRAINT FK_OFERTA_DOADOR FOREIGN KEY (ID_DOADOR) REFERENCES DOADOR (ID_DOADOR),
    CONSTRAINT CK_OFERTA_STATUS CHECK (STATUS_OFERTA IN ('DISPONIVEL', 'RESERVADA', 'ENCERRADA', 'CANCELADA'))
);
