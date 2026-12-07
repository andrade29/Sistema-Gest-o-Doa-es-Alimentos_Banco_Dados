USE doacoes_alimentos;

INSERT INTO INSTITUICAO (ID_INSTITUICAO, NOME, CNPJ, TIPO, TELEFONE, EMAIL, ENDERECO, ID_CENTRAL) VALUES
(1,  'Lar São Vicente',                  '30.000.001/0001-01', 'ASILO',               '(12) 3921-1101', 'lar.saovicente@ong.org.br',    'Rua Humaitá, 150 - São José dos Campos/SP',   1),
(2,  'Creche Sementinha',                '30.000.002/0001-02', 'CRECHE',              '(12) 3931-1102', 'sementinha@creche.org.br',     'Rua das Acácias, 42 - São José dos Campos/SP', 2),
(3,  'Associação Mãos Solidárias',       '30.000.003/0001-03', 'ONG',                 '(12) 3941-1103', 'maos@solidarias.org.br',       'Rua Vilaça, 610 - São José dos Campos/SP',    1),
(4,  'Abrigo Casa de Acolhida',          '30.000.004/0001-04', 'ABRIGO',              '(12) 3951-1104', 'acolhida@abrigo.org.br',       'Rua Antônio Afonso, 77 - Jacareí/SP',         3),
(5,  'Banco de Alimentos de Jacareí',    '30.000.005/0001-05', 'BANCO_DE_ALIMENTOS',  '(12) 3952-1105', 'banco@alimentosjacarei.org.br','Av. Siqueira Campos, 1300 - Jacareí/SP',      3),
(6,  'Projeto Prato Cheio',              '30.000.006/0001-06', 'ONG',                 '(12) 3622-1106', 'pratocheio@ong.org.br',        'Rua Visconde do Rio Branco, 20 - Taubaté/SP', 4),
(7,  'Casa do Idoso de Taubaté',         '30.000.007/0001-07', 'ASILO',               '(12) 3623-1107', 'casadoidoso@ong.org.br',       'Rua Dr. Pedro Costa, 315 - Taubaté/SP',       4),
(8,  'Creche Recanto Feliz',             '30.000.008/0001-08', 'CRECHE',              '(12) 3654-1108', 'recantofeliz@creche.org.br',   'Rua Sete de Setembro, 95 - Caçapava/SP',      5),
(9,  'Cozinha Solidária Zona Sul',       '30.000.009/0001-09', 'COZINHA_COMUNITARIA', '(12) 3932-1109', 'cozinha.zs@ong.org.br',        'Rua Serimbura, 400 - São José dos Campos/SP', 2),
(10, 'Abrigo Esperança',                 '30.000.010/0001-10', 'ABRIGO',              '(12) 3643-1110', 'esperanca@abrigo.org.br',      'Rua Major José dos Santos, 18 - Pindamonhangaba/SP', 6),
(11, 'Instituto Vida Nova',              '30.000.011/0001-11', 'ONG',                 '(12) 3933-1111', 'vidanova@instituto.org.br',    'Av. São João, 2100 - São José dos Campos/SP', 7);