-- =====================================================================
-- Sistema de Gestão de Doações de Alimentos - ICT/UNIFESP
-- SGBD: MariaDB | 01_doador.sql - cria o banco e a tabela DOADOR
-- =====================================================================

DROP DATABASE IF EXISTS doacoes_alimentos;
CREATE DATABASE doacoes_alimentos
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE doacoes_alimentos;

-- ---------------------------------------------------------------------
-- DOADOR: supermercados e grandes distribuidores
-- ---------------------------------------------------------------------
CREATE TABLE DOADOR (
    ID_DOADOR   INT          NOT NULL AUTO_INCREMENT,
    NOME        VARCHAR(100) NOT NULL,
    CNPJ        CHAR(18)     NOT NULL,
    TIPO        VARCHAR(20)  NOT NULL,
    TELEFONE    VARCHAR(20),
    EMAIL       VARCHAR(100),
    ENDERECO    VARCHAR(150),
    CONSTRAINT PK_DOADOR      PRIMARY KEY (ID_DOADOR),
    CONSTRAINT UQ_DOADOR_CNPJ UNIQUE (CNPJ),
    CONSTRAINT CK_DOADOR_TIPO CHECK (TIPO IN ('SUPERMERCADO', 'DISTRIBUIDOR'))
);
