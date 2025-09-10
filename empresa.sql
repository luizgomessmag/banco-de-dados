
-- create

CREATE TABLE cliente (
  cod_cliente int(3) PRIMARY KEY,
  nome varchar(150) NOT NULL,
  rua varchar(150),
  numero varchar(10),
  cidade varchar(100),
  CEP varchar(10),
  uf char(2),
  telefone varchar(20),
  status varchar (20),
  limite_credito decimal (10,2)
);

CREATE TABLE pedido (
  num_pedido int PRIMARY KEY,
  data_pedido date NOT NULL,
  cod_cliente int(3) NOT NULL,
  FOREIGN KEY (cod_cliente) REFERENCES cliente(cod_cliente)
);

CREATE TABLE categoria (
  cod_categoria int PRIMARY KEY,
  nome varchar(100) NOT NULL,
  descricao varchar(255)
  
);

CREATE TABLE produto (
  cod_produto int PRIMARY KEY,
  nome varchar(150) NOT NULL,
  preco decimal(10,2),
  cod_categoria int,
  FOREIGN KEY (cod_categoria) REFERENCES categoria(cod_categoria)
  
);

CREATE TABLE pedidos_produto (
  num_pedido int,
  cod_produto int,
  quantidade int NOT NULL,
  PRIMARY KEY(num_pedido, cod_produto),
  FOREIGN KEY (num_pedido) REFERENCES pedido(num_pedido),
  FOREIGN KEY (cod_produto) REFERENCES produto(cod_produto)
  
);

-- insert
INSERT INTO cliente VALUES (133, 'Clark quente', 'Rua metropolis','12','Cuiaba','7884000011','MT','6692026995','bom','560.00');
INSERT INTO cliente VALUES (144, 'Dave john', 'Rua alvorada','43','São Paulo','7884023011','SP','6665546995','ruim','232.12');
INSERT INTO cliente VALUES (155, 'adrian', 'Rua abel','14','Medianeira','7884670011','PR','6667546775','medio','200.00');
INSERT INTO cliente VALUES (166, 'sbers', 'Rua samel','5','São José','7864300011','PR','6653427895','bom','1500.00');
INSERT INTO cliente VALUES (177, 'Clark frio', 'Rua 7 de setembro','70','Curitiba','2384000011','PR','6689766993','ruim','100.00');
INSERT INTO cliente VALUES (188, 'giga', 'Rua bons viveres','432','Campo Verde','7884000022','MT','6656436778','bom','430.00');
INSERT INTO cliente VALUES (199, 'santiago', 'Rua alphaville','654','Porto Alegre','7884000132','RS','6676535335','bom','10000.00');
INSERT INTO cliente VALUES (210, 'cleitom', 'Rua francisco','321','Salvador','7884001647','BA','6676442315','bom','300.00');
INSERT INTO cliente VALUES (220, 'prometheus', 'Rua outubro','556','Primavera do leste','5678000011','MT','664328595','bom','120.00');
INSERT INTO cliente VALUES (230, 'diógenes', 'Rua barril','333','Dom Aquino','7839500011','MT','6674346976','ruim','100.00');



INSERT INTO pedido VALUES (10, 20250812,133);
INSERT INTO pedido VALUES (11, 20250611,144);
INSERT INTO pedido VALUES (12, 20250304,155);
INSERT INTO pedido VALUES (13, 20250605,166);
INSERT INTO pedido VALUES (14, 20250710,177);
INSERT INTO pedido VALUES (15, 20251209,188);
INSERT INTO pedido VALUES (16, 20251209,199);
INSERT INTO pedido VALUES (17, 20251212,210);
INSERT INTO pedido VALUES (18, 20251209,220);
INSERT INTO pedido VALUES (19, 20250602,230);


INSERT INTO categoria VALUES (2,'sabonetes','categoria destinada a sabonetes');
INSERT INTO categoria VALUES (3,'amaciantes','categoria destinada a amaciantes');
INSERT INTO categoria VALUES (5,'limpeza','categoria destinada a instrumentos de limpeza');
INSERT INTO categoria VALUES (6,'esponjas','categoria destinada a esponjas');



INSERT INTO produto VALUES (4, 'sabonete senador','3.50', 2);
INSERT INTO produto VALUES (5, 'sabonete francis','4.50', 2);
INSERT INTO produto VALUES (6, 'amaciante ype','12.00', 3);
INSERT INTO produto VALUES (7, 'amaciante dove','11.00', 3);
INSERT INTO produto VALUES (8, 'rodo caterpillar','49.99', 5);
INSERT INTO produto VALUES (9, 'esfregão mobil','12.50', 5);
INSERT INTO produto VALUES (11, 'vassoura makita','10.50', 5);
INSERT INTO produto VALUES (12, 'esponja pesada','5.50', 6);
INSERT INTO produto VALUES (13, 'esponja leve','3.50', 6);
INSERT INTO produto VALUES (14, 'esponja multiuso','6.50', 6);



INSERT INTO pedidos_produto VALUES (10, 4, 2);
INSERT INTO pedidos_produto VALUES (11, 11, 1);
INSERT INTO pedidos_produto VALUES (12, 13, 2);
INSERT INTO pedidos_produto VALUES (13, 14, 1);
INSERT INTO pedidos_produto VALUES (14, 9, 2);
INSERT INTO pedidos_produto VALUES (15, 5, 4);
INSERT INTO pedidos_produto VALUES (16, 6, 1);
INSERT INTO pedidos_produto VALUES (17, 7, 2);
INSERT INTO pedidos_produto VALUES (18, 8, 1);
INSERT INTO pedidos_produto VALUES (19, 12, 3);

SELECT * FROM cliente;

SELECT * FROM pedido;

SELECT * FROM categoria;

SELECT * FROM produto;

SELECT * FROM pedidos_produto;


