
INSERT INTO Pessoa (nome, data_nascimento, nacionalidade) VALUES
('Lucas Andrade', '1995-04-12', 'Brasileiro'),
('Mariana Souza', '1988-10-02', 'Brasileira'),
('Carlos Pereira', '1979-06-25', 'Brasileiro'),
('Empresa Alpha Ltda', '2000-01-01', 'Brasileira'),
('João Ricardo', '2001-12-20', 'Brasileiro'),
('Fernanda Lima', '1993-09-09', 'Brasileira'),
('TechPro Solutions', '2010-01-01', 'Brasileira'),
('Ana Clara', '1999-07-15', 'Brasileira'),
('Ricardo Martins', '1982-03-11', 'Brasileiro'),
('Mecânica SuperTorque', '2015-01-01', 'Brasileira');

INSERT INTO Contato (id_pessoa, telefone, email) VALUES
(1, '(11)98765-4321', 'lucas.a@email.com'),
(2, '(21)99876-5432', 'mariana.s@email.com'),
(3, '(31)97654-3210', 'carlos.p@email.com'),
(4, '(41)3000-1111', 'contato@alpha.com'),
(5, '(51)96543-2109', 'joao.r@email.com'),
(6, '(61)95432-1098', 'fernanda.l@email.com'),
(7, '(71)3500-2222', 'suporte@techpro.com'),
(8, '(81)94321-0987', 'ana.clara@email.com'),
(9, '(91)93210-9876', 'ricardo.m@email.com'),
(10, '(13)3200-3333', 'torque@email.com');

INSERT INTO Login (usuario_login, id_pessoa, senha_login, tipo_usuario) VALUES
('lucas.andrade', 1, 'senha123', 'Cliente'),
('mariana.s', 2, 'senha456', 'Cliente'),
('carlos.p', 3, 'senha789', 'Administrador'),
('alpha.ltda', 4, 'emp123', 'Gerente'),
('joao.ricardo', 5, 'senha101', 'Cliente'),
('fernanda.l', 6, 'senha202', 'Cliente'),
('techpro.sol', 7, 'sol321', 'Administrador'),
('ana.clara', 8, 'senha303', 'Cliente'),
('ricardo.m', 9, 'senha404', 'Funcionario'),
('supertorque', 10, 'mec555', 'Funcionario');

INSERT INTO Endereco (id_pessoa, pais, cidade, cep, bairro, rua, numero_rua, complemento) VALUES
(1, 'Brasil', 'São Paulo', '01000000', 'Centro', 'Av. Paulista', 101, 'Bloco A, Ap 101'),
(2, 'Brasil', 'Rio de Janeiro', '20000000', 'Copacabana', 'R. Nossa Sra.', 50, NULL),
(3, 'Brasil', 'Belo Horizonte', '30000000', 'Savassi', 'R. Getúlio Vargas', 123, NULL),
(4, 'Brasil', 'Curitiba', '80000000', 'Batel', 'R. Comendador', 200, 'Sala 5'),
(5, 'Brasil', 'Porto Alegre', '90000000', 'Moinhos de Vento', 'R. Padre Chagas', 40, NULL),
(6, 'Brasil', 'Brasília', '70000000', 'Asa Sul', 'SQS 100', 50, 'Ap 302'),
(7, 'Brasil', 'Salvador', '40000000', 'Pituba', 'Av. Paulo VI', 800, 'Sala 12'),
(8, 'Brasil', 'Recife', '50000000', 'Boa Viagem', 'Av. Boa Viagem', 300, NULL),
(9, 'Brasil', 'Belém', '66000000', 'Nazaré', 'Av. Gentil Bittencourt', 65, NULL),
(10, 'Brasil', 'Santos', '11000000', 'Gonzaga', 'Av. Ana Costa', 505, 'Loja 1');

INSERT INTO Fisica (id_pessoa, cpf, rg, renda_mensal, profissao) VALUES
(1, '11122233344', '111111111', 5500.00, 'Engenheiro de Software'),
(2, '22233344455', '222222222', 8000.50, 'Designer Gráfica'),
(3, '33344455566', '333333333', 12000.00, 'Gerente de Projetos'),
(5, '55566677788', '555555555', 3200.00, 'Estudante'),
(6, '66677788899', '666666666', 4800.00, 'Analista de Marketing'),
(8, '88899900011', '888888888', 7100.00, 'Médica'),
(9, '99900011122', '999999999', 6000.00, 'Consultor de Vendas');

INSERT INTO Juridica (id_pessoa, cnpj, razao_social, faturamento_medio_anual) VALUES
(4, '01234567000189', 'EMPRESA ALPHA LTDA', 850000.00),
(7, '89012345000167', 'TECHPRO SOLUTIONS S.A.', 2500000.00),
(10, '67890123000145', 'MECANICA SUPER TORQUE EIRELI', 420000.00);

INSERT INTO Conta_Bancaria (id_pessoa, titular_conta, tipo_conta, digito_verificador) VALUES
(1, 'Lucas Andrade', 'Fisica', 5),
(2, 'Mariana Souza', 'Fisica', 2),
(3, 'Carlos Pereira', 'Fisica', 9),
(4, 'Empresa Alpha Ltda', 'Juridica', 1),
(5, 'João Ricardo', 'Fisica', 3),
(6, 'Fernanda Lima', 'Fisica', 7),
(7, 'TechPro Solutions', 'Juridica', 0),
(8, 'Ana Clara', 'Fisica', 6),
(9, 'Ricardo Martins', 'Fisica', 8),
(10, 'Mecânica SuperTorque', 'Juridica', 4);

INSERT INTO Transacao (id_conta, conta_destino, valor) VALUES
(1, 2, 150.00),
(2, 3, 25.50),
(3, 4, 500.00),
(4, 5, 1000.00),
(5, 6, 75.20),
(6, 7, 1200.00),
(7, 8, 45.90),
(8, 9, 300.00),
(9, 10, 90.00),
(10, 1, 250.75);

INSERT INTO Investimento (id_conta, nome_investimento, valor, prazo) VALUES
(1, 'CDB Renda Fixa', 5000.00, '2026-11-18'),
(2, 'Tesouro Selic', 2000.00, '2028-11-18'),
(3, 'Ações (PETR4)', 10000.00, '2030-11-18'),
(4, 'LCI Isenta', 50000.00, '2027-05-18'),
(5, 'Fundo Imobiliário', 1500.00, '2035-11-18'),
(6, 'Previdência Privada', 3000.00, '2040-11-18'),
(7, 'Debêntures Incentivadas', 80000.00, '2029-11-18'),
(8, 'Poupança', 800.00, '2026-03-18'),
(9, 'COE Multimercado', 4000.00, '2027-11-18'),
(10, 'Fundo de Renda Fixa Simples', 10000.00, '2028-08-18');