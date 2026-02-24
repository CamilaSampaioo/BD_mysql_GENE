-- 1. Criação do Banco de Dados
CREATE DATABASE IF NOT EXISTS db_ecommerce;
USE db_ecommerce;

-- 2. Estrutura da Tabela (Mantendo os 5 atributos + ID)
CREATE TABLE IF NOT EXISTS tb_produtos (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    categoria VARCHAR(100),
    preco DECIMAL(10, 2),
    estoque INT,
    marca VARCHAR(100),
    PRIMARY KEY (id)
);

-- 3. Inserção de Novos Dados (8 registros)
INSERT INTO tb_produtos (nome, categoria, preco, estoque, marca) 
VALUES ('Console PlayStation 5', 'Games', 3800.00, 8, 'Sony'),
	   ('Câmera Mirrorless', 'Fotografia', 5200.00, 5, 'Canon'),
	   ('Lâmpada Inteligente Wi-Fi', 'Casa Inteligente', 79.90, 150, 'Positivo'),
       ('Smart TV 55" 4K', 'Eletrônicos', 2900.00, 12, 'TCL'),
       ('Mochila para Notebook', 'Acessórios', 199.00, 60, 'Targus'),
       ('Roteador Mesh Giga', 'Redes', 450.00, 25, 'TP-Link'),
       ('Microfone Condensador', 'Áudio', 850.00, 15, 'Audio-Technica'),
       ('Suporte Articulado Monitor', 'Escritório', 220.00, 30, 'ELG');

-- 4. SELECT: Produtos com valor MAIOR que 500
SELECT * FROM tb_produtos WHERE preco > 500;

-- 5. SELECT: Produtos com valor MENOR que 500
SELECT * FROM tb_produtos WHERE preco < 500;

-- 6. Atualização de Registro
-- Simulando uma reposição de estoque para o Console PS5
UPDATE tb_produtos SET estoque = 20 WHERE id = 1;

-- Verificação final
SELECT * FROM tb_produtos;