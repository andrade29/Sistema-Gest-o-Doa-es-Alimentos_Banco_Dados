create table doador ( 
	ID_DOADOR int not null auto_increment,
	NOME varchar(100) not null ,
	CNPJ char(18) not null, 
	TIPO varchar(20) not null, 
	TELEFONE varchar(20),
	EMAIL varchar(100),
	ENDERECO varchar(150),
	constraint PK_DOADOR primary key (ID_DOADOR),
	constraint UQ_DOADOR_CNPJ UNIQUE(cnpj),
	constraint CK_DOADOR_TIPO check (TIPO in ('SUPERMERCADO', 'DISTRIBUIDOR'))

); 