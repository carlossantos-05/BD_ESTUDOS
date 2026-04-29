
-- QUESTÃO 2
CREATE TABLE AUTOMOVEL(
    modelo VARCHAR(100),
    placa VARCHAR(7),
    nChassi CHAR(17),
    assegurado BOOLEAN,
    proprietario CHAR(11),
    data_Fabricacao VARCHAR(10)
)

CREATE TABLE SEGURADO(
    cpf CHAR(11),
    nome VARCHAR(150),
    dataNasc DATA,
    telefone CHAR(11)
)

CREATE TABLE SEGURO(
    id_Cadastro VARCHAR(50),
    CPFsegurado CHAR(11),
    valorSeguro NUMERIC,
    dataInicio CHAR(10),
    dataVencimento CHAR(10)
)

CREATE TABLE PERITO(
    nome VARCHAR(100),
    cpf CHAR(11),
    dataNasc CHAR(10),
    telefone CHAR(11)
)

CREATE TABLE SINISTRO(
    id_Sinistro VARCHAR(50),
    localSINISTRO TEXT,
    dataHora TIMESTAMP
)

CREATE TABLE OFICINA(ioi6ij8
    nome VARCHAR(150),
    cpf_Dono CHAR(11),
    cnpj VARCHAR(20),
    enderecço VARCHAR(200)
)

CREATE TABLE PERICIA(
    id_Pericia VARCHAR(50),
    dataHora TIMESTAMP,
    dano TEXT,
    percaTotal BOOLEAN
)

CREATE TABLE REPARO (
    -- id_Reparo VARCHAR(50),
    -- placa_Veiculo CHAR(7)
)

-- QUESTÃO 3
ALTER TABLE AUTOMOVEL
ADD PRIMARY KEY (nChassi);
ALTER TABLE SEGURADO
ADD PRIMARY KEY (cpf);
ALTER TABLE SEGURO
ADD PRIMARY KEY (id_Cadastro);
ALTER TABLE PERITO
ADD PRIMARY KEY (cpf);
ALTER TABLE SINISTRO
ADD PRIMARY KEY (id_Sinistro);
ALTER TABLE OFICINA
ADD PRIMARY KEY (nome, cpf_Dono);
ALTER TABLE PERICIA
ADD PRIMARY KEY (id_Pericia);
ALTER TABLE REPARO
ADD PRIMARY KEY (id_Reparo);


--
CREATE TABLE AUTOMOVEL(
    modelo VARCHAR(100),
    placa VARCHAR(7),
    nChassi CHAR(17),
    assegurado BOOLEAN,
    proprietario CHAR(11),
    data_Fabricacao VARCHAR(10),
    PRIMARY KEY (nChassi)
)

CREATE TABLE SEGURADO(
    cpf CHAR(11),
    nome VARCHAR(150),
    dataNasc DATA,
    telefone CHAR(11),
    PRIMARY KEY (cpf)
)

CREATE TABLE SEGURO (
    id_Cadastro VARCHAR(50),
    CPFsegurado CHAR(11),
    valorSeguro NUMERIC,
    dataInicio CHAR(10),
    dataVencimento CHAR(10),
    PRIMARY KEY (id_Cadastro)
)

CREATE TABLE PERITO (
    nome VARCHAR(100),
    cpf CHAR(11),
    dataNasc CHAR(10),
    telefone CHAR(11),
    PRIMARY KEY (cpf)
)

CREATE TABLE SINISTRO (
    id_Sinistro VARCHAR(50),
    localSINISTRO TEXT,
    dataHora TIMESTAMP,
    PRIMARY KEY (id_Sinistro)
)

CREATE TABLE PERICIA (
    id_Pericia VARCHAR(50),
    dataHora TIMESTAMP,
    dano TEXT,
    percaTotal BOOLEAN,
    PRIMARY KEY (id_Pericia)
)

CREATE TABLE OFICINA (
    nome VARCHAR(150),
    cpf_Dono CHAR(11),
    cnpj VARCHAR(20),
    enderecço VARCHAR(200),
    PRIMARY KEY (cnpj)
)

CREATE TABLE REPARO (
    id_Reparo VARCHAR(50),
    placa_Veiculo CHAR(7),
    PRIMARY KEY (id_Reparo)
)