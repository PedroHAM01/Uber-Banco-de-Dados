CREATE DATABASE Uber;
USE Uber;


CREATE TABLE usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL, 
    email VARCHAR(50) NOT NULL,
    telefone BIGINT,
    cpf BIGINT,
    sexo ENUM('M', 'F'),
    data_nascimento DATE
);


CREATE TABLE corrida (
    id_corrida INT AUTO_INCREMENT PRIMARY KEY,
    status_corrida ENUM('Online', 'Em Andamento', 'Offline') NOT NULL,
    data_hora_inicio DATETIME,
    data_hora_fim DATETIME,
    local_origem VARCHAR(100),
    local_destino VARCHAR(100),
    distancia_km DECIMAL(5,2),
    tempo_estimado INT
);

CREATE TABLE pagamento (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    valor DECIMAL(8,2),
    forma_de_pagamento ENUM('Débito', 'Crédito', 'Pix', 'Boleto'),
    data_de_pagamento DATE,
    status_pagamento ENUM('Aprovado', 'Pendente', 'Cancelado')
);

CREATE TABLE avaliacao (
    id_avaliacao INT AUTO_INCREMENT PRIMARY KEY,
    nota ENUM('1','2','3','4','5'),
    comentario VARCHAR(200),
    data_avaliacao DATETIME
);

CREATE TABLE motorista (
    id_motorista INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL, 
    email VARCHAR(50) NOT NULL,
    telefone BIGINT NOT NULL,
    cnh BIGINT NOT NULL,
    nota_media ENUM('1','2','3','4','5')
);

-- Tabela de veículos
CREATE TABLE veiculo (
    id_veiculo INT AUTO_INCREMENT PRIMARY KEY,
    placa VARCHAR(10) NOT NULL,
    modelo VARCHAR(30) NOT NULL,
    cor VARCHAR(15) NOT NULL,
    ano YEAR,
    categoria ENUM('Uber X', 'Comfort', 'Black', 'Black SUV', 'UberXL', 'Uber Bag', 'Uber Moto', 'UberX Vip', 'UberPool')
);

INSERT INTO usuario (nome, email, telefone, cpf, sexo, data_nascimento) VALUES
('Fernanda Silva', 'fernanda.silva@gmail.com', 11976287549, 12332112312, 'F', '2006-06-14'),
('João Pereira', 'joaop@gmail.com', 11987654321, 45665445665, 'M', '1998-02-23'),
('Maria Souza', 'maria.souza@gmail.com', 11999887766, 78998778998, 'F', '1989-11-10'),
('Carlos Lima', 'carlos.lima@gmail.com', 11912345678, 32112332112, 'M', '2000-05-03');

INSERT INTO motorista (nome, email, telefone, cnh, nota_media) VALUES
('Paulo Santos', 'paulo.santos@gmail.com', 11922223333, 98765432100, '5'),
('Ana Rocha', 'ana.rocha@gmail.com', 11911112222, 12345678900, '4'),
('Roberto Costa', 'roberto.costa@gmail.com', 11933334444, 45678912300, '5'),
('Fabio Zanon', 'fabio.zanon@gmail.com', 1197775555, 45627841700, null);

INSERT INTO veiculo (placa, modelo, cor, ano, categoria) VALUES
('ABC1A23', 'Onix', 'Preto', 2020, 'Uber X'),
('XYZ9B88', 'Corolla', 'Prata', 2021, 'Comfort'),
('LMN3C55', 'Civic', 'Branco', 2019, 'Black');

INSERT INTO corrida (status_corrida, data_hora_inicio, data_hora_fim, local_origem, local_destino, distancia_km, tempo_estimado) VALUES
('Online', '2025-11-06 08:00:00', '2025-11-06 08:30:00', 'Av. Paulista, 1000', 'Rua Augusta, 500', 5.5, 30),
('Em Andamento', '2025-11-06 09:00:00', NULL, 'Rua Vergueiro, 300', 'Praça da Sé', 3.2, 15),
('Offline', '2025-11-05 18:00:00', '2025-11-05 18:45:00', 'Av. dos Bandeirantes, 2000', 'Shopping Ibirapuera', 10.0, 45);

INSERT INTO pagamento (valor, forma_de_pagamento, data_de_pagamento, status_pagamento) VALUES
(25.50, 'Pix', '2025-11-06', 'Aprovado'),
(15.75, 'Crédito', '2025-11-06', 'Pendente'),
(48.00, 'Débito', '2025-11-05', 'Aprovado');

INSERT INTO avaliacao (nota, comentario, data_avaliacao) VALUES
('5', 'Motorista muito educado e pontual!', '2025-11-06 08:45:00'),
('4', 'Viagem tranquila, mas o carro estava quente.', '2025-11-06 09:20:00'),
('5', 'Excelente corrida!', '2025-11-05 18:50:00');

/*Selects Básicos*/
select * from usuario;

select * from corrida;

select * from pagamento;

select * from avaliacao;

select * from motorista;

select nome, email, telefone
from usuario
where  nome = 'Maria Souza'
and telefone = 11999887766
or telefone = 11912345678;

/* INNER JOIN */
select m.nota_media, m.nome, a.nota, a.comentario, a.data_avaliacao
from motorista as m
inner join avaliacao as a
	on m.nota_media = a.nota;
    
/* LEFT JOIN */
select m.nota_media, m.nome, a.nota, a.comentario, a.data_avaliacao
from motorista as m
left join avaliacao as a
	on m.nota_media = a.nota;
    
/* RIGHT JOIN */
select m.nota_media, m.nome, a.nota, a.comentario, a.data_avaliacao
from motorista as m
right join avaliacao as a
	on m.nota_media = a.nota;
    
/* OUTER JOIN */
select m.nota_media, m.nome, a.nota, a.comentario, a.data_avaliacao
from motorista as m
right join avaliacao as a
	on m.nota_media = a.nota
    
union
    
select m.nota_media, m.nome, a.nota, a.comentario, a.data_avaliacao
from motorista as m
left join avaliacao as a
	on m.nota_media = a.nota;

/* OUTER EXCLUDING JOIN */
select m.nota_media, m.nome, a.nota, a.comentario, a.data_avaliacao
from motorista as m
right join avaliacao as a
	on m.nota_media = a.nota
    where m.nota_media is null or a.nota is null
    
union
    
select m.nota_media, m.nome, a.nota, a.comentario, a.data_avaliacao
from motorista as m
left join avaliacao as a
	on m.nota_media = a.nota
    where m.nota_media is null or a.nota is null;

/* Funções de Agregação */
select count(*) 
	as Quantidade_Motoristas 
		from motorista;
    
	select count(distinct id_usuario) as Quantidade_Usuarios_Uber from usuario;

    drop table motorista;