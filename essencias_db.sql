create database essencias_db;
use essencias_db;

create table fornecedor (
    id_fornecedor INT AUTO_INCREMENT PRIMARY KEY,
    razao_social VARCHAR(150) NOT NULL,
    cnpj VARCHAR(14) NOT NULL,
    telefone VARCHAR(20)
);

create table usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    login VARCHAR(50) NOT NULL,
    senha VARCHAR(50) NOT NULL,
    tipo_usuario ENUM('OPERADOR','GESTOR') NOT NULL
);

create table cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    cpf VARCHAR(11),
    limite_crediario DECIMAL(6,2) NOT NULL
);

create table produto (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    descricao VARCHAR(120) NOT NULL,
    preco_venda DECIMAL(10,2) NOT NULL,
    preco_custo DECIMAL(10,2) NOT NULL,
    id_fornecedor INT,
    FOREIGN KEY (id_fornecedor) REFERENCES fornecedor(id_fornecedor)
);

create table estoque (
    id_produto INT PRIMARY KEY,
    quantidade INT NOT NULL DEFAULT 0
);

create table caixa (
    id_caixa INT AUTO_INCREMENT PRIMARY KEY,
    data_abertura DATETIME NOT NULL,
    data_fechamento DATETIME,
    saldo_inicial DECIMAL(10,2) NOT NULL,
    saldo_final DECIMAL(10,2),
    id_usuario INT,
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
);

create table venda (
    id_venda INT AUTO_INCREMENT PRIMARY KEY,
    data_hora DATETIME NOT NULL,
    id_usuario INT,
    id_cliente INT,
    id_caixa INT,
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario),
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
    FOREIGN KEY (id_caixa) REFERENCES caixa(id_caixa)
);

create table item_venda (
    id_venda INT,
    id_produto INT,
    quantidade INT NOT NULL,
    valor_unitario DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_venda, id_produto),
    FOREIGN KEY (id_venda) REFERENCES venda(id_venda),
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);

create table pagamento (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    id_venda INT,
    forma ENUM('DINHEIRO','CARTAO','PIX','CREDIARIO') NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_venda) REFERENCES venda(id_venda)
);

create table recibo (
    id_recibo INT AUTO_INCREMENT PRIMARY KEY,
    id_venda INT,
    FOREIGN KEY (id_venda) REFERENCES venda(id_venda)
);

create table compra (
    id_compra INT AUTO_INCREMENT PRIMARY KEY ,
    data_hora DATETIME NOT NULL,
    id_fornecedor INT,
    nota_fiscal VARCHAR(30) NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_fornecedor) REFERENCES fornecedor(id_fornecedor)
);

create table item_compra (
    id_compra INT,
    id_produto INT,
    quantidade INT NOT NULL DEFAULT 0,
    preco_custo DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_compra, id_produto),
    FOREIGN KEY (id_compra) REFERENCES compra(id_compra),
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);

create table despesas (
    id_despesa INT AUTO_INCREMENT PRIMARY KEY,
    descricao VARCHAR(100) NOT NULL,
    valor DECIMAL(8,2) NOT NULL,
    data_pagamento DATETIME NOT NULL,
    categoria ENUM('Água/Energia', 'Salário', 'Manutenção')
);

insert into fornecedor (razao_social, cnpj, telefone)
values ('Pará Essencias', '14875842000182', '(91) 93247-8749');

insert into usuario (nome, login, senha, tipo_usuario)
values ('Gabriel Saulo', 'PA_Gabr', '4722', 'OPERADOR');


select * from fornecedor;
select * from usuario;