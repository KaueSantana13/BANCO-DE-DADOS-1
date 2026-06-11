-- =====================================================
-- TABELA CLIENTE
-- =====================================================

CREATE TABLE Cliente (
    cpf VARCHAR(11) NOT NULL,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(15),
    PRIMARY KEY (cpf)
);

-- =====================================================
-- TABELA VENDEDOR
-- =====================================================

CREATE TABLE Vendedor (
    matricula INT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    PRIMARY KEY (matricula)
);

-- =====================================================
-- TABELA FORNECEDOR
-- =====================================================

CREATE TABLE Fornecedor (
    cnpj VARCHAR(14) NOT NULL,
    nome_empresa VARCHAR(100) NOT NULL,
    contato VARCHAR(100),
    PRIMARY KEY (cnpj)
);

-- =====================================================
-- TABELA SERVICO
-- =====================================================

CREATE TABLE Servico (
    codigo_servico INT AUTO_INCREMENT,
    tipo VARCHAR(50) NOT NULL,
    descricao VARCHAR(150) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    cnpj_fornecedor VARCHAR(14) NOT NULL,
    PRIMARY KEY (codigo_servico),
    FOREIGN KEY (cnpj_fornecedor)
        REFERENCES Fornecedor(cnpj)
);

-- =====================================================
-- TABELA VENDA
-- =====================================================

CREATE TABLE Venda (
    id_venda INT AUTO_INCREMENT,
    data_venda DATE NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    cpf_cliente VARCHAR(11) NOT NULL,
    matricula_vendedor INT NOT NULL,
    PRIMARY KEY (id_venda),
    FOREIGN KEY (cpf_cliente)
        REFERENCES Cliente(cpf),
    FOREIGN KEY (matricula_vendedor)
        REFERENCES Vendedor(matricula)
);

-- =====================================================
-- TABELA ITEM_VENDA_SERVICO
-- =====================================================

CREATE TABLE Item_Venda_Servico (
    id_venda INT NOT NULL,
    codigo_servico INT NOT NULL,
    quantidade INT NOT NULL DEFAULT 1,
    PRIMARY KEY (id_venda, codigo_servico),
    FOREIGN KEY (id_venda)
        REFERENCES Venda(id_venda),
    FOREIGN KEY (codigo_servico)
        REFERENCES Servico(codigo_servico)
);

-- =====================================================
-- TABELA RECEBIMENTO_CLIENTE
-- =====================================================

CREATE TABLE Recebimento_Cliente (
    id_recebimento INT AUTO_INCREMENT,
    forma_pagamento VARCHAR(30) NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    status_recebimento VARCHAR(20) NOT NULL,
    id_venda INT NOT NULL,
    PRIMARY KEY (id_recebimento),
    FOREIGN KEY (id_venda)
        REFERENCES Venda(id_venda)
);

-- =====================================================
-- TABELA PAGAMENTO_FORNECEDOR
-- =====================================================

CREATE TABLE Pagamento_Fornecedor (
    id_pagamento INT AUTO_INCREMENT,
    valor_custo DECIMAL(10,2) NOT NULL,
    data_limite DATE NOT NULL,
    id_venda INT NOT NULL,
    cnpj_fornecedor VARCHAR(14) NOT NULL,
    PRIMARY KEY (id_pagamento),
    FOREIGN KEY (id_venda)
        REFERENCES Venda(id_venda),
    FOREIGN KEY (cnpj_fornecedor)
        REFERENCES Fornecedor(cnpj)
);

-- =====================================================
-- TABELA COMISSAO
-- =====================================================

CREATE TABLE Comissao (
    id_comissao INT AUTO_INCREMENT,
    valor_liquido DECIMAL(10,2) NOT NULL,
    id_venda INT NOT NULL,
    PRIMARY KEY (id_comissao),
    FOREIGN KEY (id_venda)
        REFERENCES Venda(id_venda)
);

-- =====================================================
-- INSERTS
-- =====================================================

INSERT INTO Vendedor (nome)
VALUES ('Carlos Silva');

INSERT INTO Cliente (cpf, nome, telefone)
VALUES ('12345678901', 'Ana Souza', '11999998888');

INSERT INTO Fornecedor (cnpj, nome_empresa, contato)
VALUES ('99888777000111', 'Hotel Paraiso Ltda', 'gerencia@hotel.com');

INSERT INTO Servico (tipo, descricao, preco, cnpj_fornecedor)
VALUES ('Hospedagem', 'Suite Master 5 Noites', 2500.00, '99888777000111');

INSERT INTO Venda (data_venda, valor_total, cpf_cliente, matricula_vendedor)
VALUES ('2026-06-10', 2500.00, '12345678901', 1);

INSERT INTO Item_Venda_Servico (id_venda, codigo_servico, quantidade)
VALUES (1, 1, 1);

INSERT INTO Recebimento_Cliente (
    forma_pagamento,
    valor_total,
    status_recebimento,
    id_venda
)
VALUES (
    'Cartao de Credito',
    2500.00,
    'Aprovado',
    1
);

INSERT INTO Pagamento_Fornecedor (
    valor_custo,
    data_limite,
    id_venda,
    cnpj_fornecedor
)
VALUES (
    1800.00,
    '2026-07-10',
    1,
    '99888777000111'
);

INSERT INTO Comissao (
    valor_liquido,
    id_venda
)
VALUES (
    150.00,
    1
);

SELECT
    V.data_venda AS 'Data da Venda',
    Ven.nome AS 'Nome do Vendedor',
    C.nome AS 'Nome do Cliente',
    RC.valor_total AS 'Valor Total Pago pelo Cliente',
    PF.valor_custo AS 'Valor de Custo do Fornecedor',
    Com.valor_liquido AS 'Valor da Comissao do Consultor'
FROM Venda V
INNER JOIN Vendedor Ven
    ON V.matricula_vendedor = Ven.matricula
INNER JOIN Cliente C
    ON V.cpf_cliente = C.cpf
INNER JOIN Recebimento_Cliente RC
    ON V.id_venda = RC.id_venda
INNER JOIN Pagamento_Fornecedor PF
    ON V.id_venda = PF.id_venda
INNER JOIN Comissao Com
    ON V.id_venda = Com.id_venda;
