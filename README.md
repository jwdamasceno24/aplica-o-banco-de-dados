🗂️ 1. Introdução da Prática - Ambientação
Vamos imaginar um banco de dados como um armário de arquivos digital, onde guardamos informações organizadas para facilitar o acesso e o entendimento.
Dentro desse “armário”, as tabelas funcionam como gavetas específicas, cada uma dedicada a um tipo de informação. Por exemplo, uma tabela chamada Clientes pode conter os dados dos clientes de uma loja — como nome, telefone, e e-mail — enquanto outra tabela chamada Pedidos armazena informações sobre as compras feitas.
Cada linha da tabela representa um registro, ou seja, uma ocorrência específica (como um cliente ou um pedido). E cada coluna representa um campo, como “nome” ou “data da compra”.

🛠️ 2. Exemplos de Comandos para Criação de Tabelas
| id_cliente |     nome      |    telefone     |
|------------|---------------|-----------------|
|     1      | Ana Oliveira  | (11) 91234-5678 |
|     2      | Pedro Santos  | (21) 98888-1122 |
Para criar a tabela acima, é necessário efetuar o comando abaixo:

CREATE TABLE Clientes (
    id_cliente INT PRIMARY KEY,
    nome VARCHAR(100),
    telefone VARCHAR(20)
);
 
Para inserir os registros na tabela acima, é necessário efetuar os comandos abaixo:

INSERT INTO Clientes (id_cliente, nome, telefone)
VALUES (1, 'Ana Oliveira', '(11) 91234-5678');
INSERT INTO Clientes (id_cliente, nome, telefone)
VALUES (2, 'Pedro Santos', '(21) 98888-1122');
 
Para consultar os registros na tabela acima, é necessário efetuar o comando abaixo:

SELECT * FROM Clientes;
📋 3. Exemplo de Resposta da Prática
Dadas as tabelas abaixo, quais são os comandos para criar, inserir e visualizar os registros das tabelas desenhadas.

Tabela de Contatos

# Tabela de Contatos

| Nome do Contato |    Telefone    |
|-----------------|----------------|
| Jose            | (11) 98765-4321|
| Joao            | (21) 92587-6321|
| Antonio         | (11) 93654-7854|
| Maria           | (11) 96547-8523|
 
Comandos:

CREATE TABLE Contatos (
    id INT PRIMARY KEY,
    nome VARCHAR(100),
    telefone VARCHAR(20)
);

INSERT INTO Contatos (nome, telefone)
VALUES
    ('Jose', '(11)98765-4321'),
    ('Joao', '(21)92587-6321'),
    ('Antonio', '(11)93654-7854'),
    ('Maria', '(11)96547-8523');

SELECT * FROM Contatos;
