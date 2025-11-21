CREATE DATABASE netbank;
USE netbank;

CREATE TABLE Pessoa(

	id_pessoa INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(40) NOT NULL,
    data_nascimento DATE NOT NULL,
    nacionalidade VARCHAR(40) NOT NULL

);

CREATE TABLE Contato(

	id_contato INT AUTO_INCREMENT PRIMARY KEY,
    id_pessoa INT NOT NULL,
    FOREIGN KEY (id_pessoa) REFERENCES Pessoa(id_pessoa),
    telefone VARCHAR(15) NOT NULL,
    email VARCHAR(20) NOT NULL

);

CREATE TABLE Login(

	id_login INT AUTO_INCREMENT PRIMARY KEY,
    usuario_login varchar(20) NOT NULL,
    id_pessoa INT NOT NULL,
    FOREIGN KEY (id_pessoa) REFERENCES Pessoa(id_pessoa),
    senha_login varchar(20) NOT NULL,
    tipo_usuario ENUM("Cliente","Administrador","Gerente","Funcionario") DEFAULT "Cliente"

);

CREATE TABLE Endereco(

	id_endereco INT AUTO_INCREMENT PRIMARY KEY,
    id_pessoa INT NOT NULL,
    FOREIGN KEY (id_pessoa) REFERENCES Pessoa(id_pessoa),
    pais varchar(100) NOT NULL,
    cidade varchar(100) NOT NULL,
    cep varchar(8) NOT NULL,
    bairro varchar(20) NOT NULL,
    rua varchar(100) NOT NULL,
    numero_rua TINYINT NOT NULL,
    complemento varchar(100)
    
);

CREATE TABLE Fisica(

	id_pessoa_fisica INT AUTO_INCREMENT PRIMARY KEY,
    id_pessoa INT NOT NULL,
    FOREIGN KEY (id_pessoa) REFERENCES Pessoa(id_pessoa),
    cpf varchar(11) NOT NULL,
    rg varchar(11) NOT NULL,
    renda_mensal decimal(8,2),
    profissao varchar(255) NOT NULL

);

CREATE TABLE Juridica(

	id_pessoa_juridica INT AUTO_INCREMENT PRIMARY KEY,
    id_pessoa INT NOT NULL,
    FOREIGN KEY (id_pessoa) REFERENCES Pessoa(id_pessoa),
    cnpj varchar(20) NOT NULL,
    razao_social varchar(40) NOT NULL,
    faturamento_medio_anual decimal(11,2)
    
);

CREATE TABLE Conta_Bancaria(

	id_conta INT AUTO_INCREMENT PRIMARY KEY,
    id_pessoa INT NOT NULL,
    FOREIGN KEY (id_pessoa) REFERENCES Pessoa(id_pessoa),
    titular_conta varchar(40) NOT NULL,
    tipo_conta enum("Fisica","Juridica") NOT NULL,
    digito_verificador TINYINT NOT NULL

);

CREATE TABLE Transacao(
	
    id_transacao INT AUTO_INCREMENT PRIMARY KEY,
    id_conta INT NOT NULL,
    FOREIGN KEY (id_conta) REFERENCES Conta_Bancaria(id_conta),
    conta_destino INT NOT NULL,
    valor decimal(8,2) NOT NULL,
    data_transacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

CREATE TABLE Investimento(

	id_investimento INT AUTO_INCREMENT PRIMARY KEY,
    id_conta INT NOT NULL,
    FOREIGN KEY (id_conta) REFERENCES Conta_Bancaria(id_conta),
    nome_investimento varchar(255) NOT NULL,
    valor decimal(8,2) NOT NULL,
    prazo date NOT NULL,
    data_investimento TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    

);

