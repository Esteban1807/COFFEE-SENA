create database CafeDB;
use CafeDB;

create table Establishment (
    id_estab int auto_increment Primary Key,
    sucursal varchar(255) not null,
    departamento varchar(255) not null,
    municipio varchar(255) not null,
    address varchar(255) not null
);

create table Customer (
    id_customer int auto_increment Primary Key,
    id_cart int not null,
    name varchar(255) not null,
    email varchar(255) not null unique,
    phone int not null,
    password varchar(255) not null,
    address varchar(255) not null,
    foreign key (id_cart) References Cart(id_cart)
);

create table Product (
    id_prod int auto_increment Primary Key,
    name varchar(255) not null,
    description varchar(255),
    price int not null
);

create table Cart (
    id_cart int auto_increment Primary Key,
    id_product int not null,
    amount int not null,
    subtotal int not null,
    foreign key (id_product) References Product(id_prod)
);

create table Bill (
    id_bill int auto_increment Primary Key,
    id_estab int not null,
    id_customer int not null,
    date date NOT NULL,
    total int not null,
    foreign key (id_estab) References Establishment(id_estab),
    foreign key (id_customer) References Customer(id_customer),
);




