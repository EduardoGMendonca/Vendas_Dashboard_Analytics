-- Clientes
INSERT INTO clientes (nome, cidade, estado, idade, sexo) VALUES
('Ana Souza', 'São Paulo', 'SP', 28, 'F'),
('Carlos Lima', 'Rio de Janeiro', 'RJ', 35, 'M'),
('Mariana Silva', 'Belo Horizonte', 'MG', 42, 'F'),
('João Pedro', 'Curitiba', 'PR', 31, 'M'),
('Fernanda Costa', 'Porto Alegre', 'RS', 25, 'F'),
('Ricardo Gomes', 'Recife', 'PE', 39, 'M'),
('Patrícia Alves', 'Salvador', 'BA', 29, 'F');

-- Produtos
INSERT INTO produtos (nome, categoria, preco, custo) VALUES
('Notebook Dell', 'Eletrônicos', 3500.00, 2800.00),
('Smartphone Samsung', 'Eletrônicos', 2200.00, 1700.00),
('Fone Bluetooth', 'Acessórios', 300.00, 150.00),
('Mouse Gamer', 'Acessórios', 150.00, 80.00),
('Geladeira Brastemp', 'Eletrodomésticos', 4800.00, 3900.00),
('Cafeteira Nespresso', 'Eletrodomésticos', 600.00, 400.00),
('TV LG 50"', 'Eletrônicos', 2900.00, 2300.00);

-- Vendas
INSERT INTO vendas (id_cliente, id_produto, data_venda, quantidade, valor_total) VALUES
(1, 1, '2025-01-15', 1, 3500.00),
(2, 2, '2025-01-20', 1, 2200.00),
(3, 3, '2025-02-05', 2, 600.00),
(4, 4, '2025-02-10', 1, 150.00),
(5, 5, '2025-03-02', 1, 4800.00),
(6, 6, '2025-03-15', 1, 600.00),
(7, 7, '2025-03-25', 2, 5800.00),
(1, 2, '2025-04-01', 1, 2200.00),
(2, 3, '2025-04-12', 1, 300.00),
(3, 1, '2025-05-01', 1, 3500.00),
(4, 6, '2025-05-05', 1, 600.00),
(5, 4, '2025-06-01', 2, 300.00),
(6, 7, '2025-06-15', 1, 2900.00),
(7, 5, '2025-06-20', 1, 4800.00);