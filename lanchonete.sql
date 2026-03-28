CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20)
);

CREATE TABLE produtos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco NUMERIC(10,2) NOT NULL
);

CREATE TABLE pedidos (
    id SERIAL PRIMARY KEY,
    cliente_id INT REFERENCES clientes(id),
    data_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pendente'
);

CREATE TABLE itens_pedido (
    id SERIAL PRIMARY KEY,
    pedido_id INT REFERENCES pedidos(id),
    produto_id INT REFERENCES produtos(id),
    quantidade INT,
    preco_unitario NUMERIC(10,2)
);

INSERT INTO clientes (nome, telefone)
VALUES ('João', '81999999999');

INSERT INTO produtos (nome, preco)
VALUES 
('Hambúrguer', 15.00),
('Refrigerante', 6.00);

INSERT INTO pedidos (cliente_id)
VALUES (1);

INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, preco_unitario)
VALUES 
(1, 1, 2, 15.00),
(1, 2, 1, 6.00);

INSERT INTO clientes (nome, telefone)
VALUES ('Paulo', '81999405216');

INSERT INTO produtos (nome, preco)
VALUES 
('Hambúrguer Duplo', 25.00),
('Refrigerante 1L', 10.00);

INSERT INTO pedidos (cliente_id)
VALUES (2);

INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, preco_unitario)
VALUES 
(1, 1, 2, 25.00),
(1, 2, 1, 10.00);

SELECT pedidos.id, clientes.nome, pedidos.data_pedido
FROM pedidos
JOIN clientes ON pedidos.cliente_id = clientes.id;

SELECT 
    pedido_id,
    SUM(quantidade * preco_unitario) AS total
FROM itens_pedido
GROUP BY pedido_id;

SELECT produtos.nome, itens_pedido.quantidade
FROM itens_pedido
JOIN produtos ON itens_pedido.produto_id = produtos.id;