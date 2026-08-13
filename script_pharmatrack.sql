create database if not exists pharmatrack;
use pharmatrack;
create table tb_usuario (
	id int primary key auto_increment,
    nome varchar(100) not null,
    email varchar(100) not null,
    senha varchar(255) not null,
    role enum('OPERADOR_LOGISTICO','ENTREGADOR')
);

create table tb_encomenda(
	id int primary key auto_increment,
    codigo_rastreio varchar(50),
    status enum('EM SEPARAÇÃO','EM TRANSFERÊNCIA','EM ROTA DE ENTREGA','ENTREGUE','ENTREGA RETIDA') default 'EM SEPARAÇÃO',
    codigo_pin varchar(6),
    tentativas_pin int default 0,
    email_cliente varchar(100),
    entregador_id int,
    foreign key (entregador_id) references tb_usuario (id)
);

create table tb_historico_encomenda (
	id int primary key auto_increment,
    status enum('EM SEPARAÇÃO','EM TRANSFERÊNCIA','EM ROTA DE ENTREGA','ENTREGUE','ENTREGA RETIDA') default 'EM SEPARAÇÃO',
    data datetime not null,
    local varchar(255) not null,
    encomenda_id int not null,
    foreign key (encomenda_id) references tb_encomenda(id)
);

create table tb_medicamento (
	id int primary key auto_increment,
    nome varchar(255),
    quantidade int not null,
    encomenda_id int not null,
    foreign key (encomenda_id) references tb_encomenda(id)
);