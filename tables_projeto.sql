create database sistema;

use sistema;

create table login_adm(
id_adm int primary key identity (1,1),
usuario varchar (64) not null,
senha varchar (64) not null
);

create table cadastramento_servico(
id_servico int primary key identity (1,1),
nome varchar (64) not null,
tipo_servico varchar (100) not null,
valor decimal (6,2) not null,
quantidade int,
prazo_entrega int not null,
data_pedido datetime not null
);

create table cadastramento_clientes(
id int primary key identity (1,1),
nome varchar (64) not null,
empresa varchar (64) not null, 
cpf_cnpj char (22) not null,
tel varchar (20) not null,
email varchar (64) not null
);

create table cadastro_pedido(
id_pedido int primary key identity (1,1),
id_cliente int not null, 
id_servico int not null,
empresa varchar (64) not null,
servico varchar (64) not null,
observacao varchar (300) not null,
FOREIGN KEY (id_cliente) REFERENCES cadastramento_clientes(id),
FOREIGN KEY (id_servico) REFERENCES cadastramento_servico(id_servico)
);

