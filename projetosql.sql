-- criação do banco de dados para o cenário de E-Commerce
create database ecommerce;
use ecommerce;

-- criar tabela cliente

create table clients(
		idClient int auto_increment primary key,
        Fname varchar(10),
        Minit char(3),
        Lname varchar(20),
        CPF char(11) not null,
        Address varchar(30),
        constraint unique_cof_client unique(CPF)
);

desc clients;

-- criar tabela produto

create table product(
		idProduct int auto_increment primary key,
        Pname varchar(10) not null,
        classification_kids bool default false,
		category enum('Eletrônico', 'Vestimenta', 'Brinquedos', 'Alimentos', 'Móveis') not null,
        avaliação float default 0,
        size varchar(10)
        );


-- criar tabela de pagamento

create table payments(
		idClient int,
        idPayment int,
        typePayment enum('Boleto', 'Cartão', 'Dois Cartões'),
        limitAvailable float,
        primary key(id_Client, id_Payment)
);


-- criar tabela pedido

create table orders(
		idOrder int auto_increment primary key,
        idOrderClient int,
        orderStatus enum('Cancelado', 'Confirmado', 'Em Processamento') default 'Em processamento',
        orderDescription varchar(255),
        sendValue float default 10,
        paymentCash bool default false,
        constraint fk_orders_client foreign key (idOrderClient) references clients(idClient)
);
desc orders;


-- criar tabela de estoque
create table productStorage (
		idProdStorage int auto_increment primary key,
        storageLocation varchar(255),
        quantity int default 0
);


-- criar tabela de fornecedor
create table supplier(
		idSupplier int auto_increment primary key,
        SocialName varchar(255) not null,
        CNPJ char(15) not null,
        contact char(11) not null,
        constraint unique_supplier unique (CNPJ)
);
desc supplier;


-- criar tabela de vendedor
create table seller(
		idSeller int auto_increment primary key,
        SocialName varchar(255) not null,
        AbstName varchar(255),
        CNPJ char(15),
        CPF char(9),
        location varchar(255),
        contact char(11) not null,
        constraint unique_cnpj_seller unique (CNPJ),
        constraint unique_cpf_seller unique (CPF)
);


create table productSeller(
		idPseller int,
        idProduct int,
        prodQuantity int default 1,
        primary key (idPseller, idProduct),
        constraint fk_product_seller foreign key (idPseller) references seller(idSeller),
		constraint fk_product_product foreign key (idProduct) references product(idProduct)
);
desc productSeller;

create table productOrder(
		idPOproduct int,
        idPOorder int,
        poQuantity int default 1,
        poStatus enum('Disponível', 'Sem estoque') default 'Disponível',
        primary key (idPOproduct, idPOorder),
        constraint fk_productorder_seller foreign key (idPOproduct) references product(idProduct),
		constraint fk_productorder_product foreign key (idPOorder) references orders(idOrder)
);


create table storageLocation(
		idLproduct int,
        idLstorage int,
        location varchar (255) not null,
        primary key (idLproduct, idLstorage),
        constraint fk_storagelocation_product foreign key (idLproduct) references product(idProduct),
		constraint fk_storagelocation_storage foreign key (idLstorage) references productStorage(idProdStorage)

);


create table productSupplier(
		idPsSupplier int,
        idPsProduct int,
        quantity int not null,
        primary key (idPsSupplier, idPsProduct),
        constraint fk_productsupplier_supplier foreign key (idPsSupplier) references supplier(idSupplier),
		constraint fk_productsupplier_product foreign key (idPsProduct) references product(idProduct)

);


show tables;

