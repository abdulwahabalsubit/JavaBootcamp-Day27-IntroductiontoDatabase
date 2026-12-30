create database store;
use store;
/*
  drop table order_products;
  drop table products;
  drop table orders;
  drop table users;
  drop table countries;
*/

create table countries
(
    code           int primary key auto_increment,
    name           varchar(20) unique,
    continent_name varchar(20) not null
);

create table users
(
    id            int primary key auto_increment,
    full_name     varchar(20),
    email         varchar(30) unique not null,
    gender        char(1) check (gender = 'm' or gender = 'f'),
    date_of_brith varchar(15),
    created_at    datetime default current_date,
    country_code  int                not null
);

create table orders
(
    id         int primary key auto_increment,
    user_id    int not null,
    status     varchar(6) check ( status = 'start' or status = 'finish' ),
    created_at datetime default current_date
);
create table products
(
    id        int primary key auto_increment,
    name      varchar(10) not null,
    price     int      default 0,
    status    varchar(10) check ( status = 'valid' or status = 'expired' ),
    create_at datetime default current_date
);

create table order_products
(
    order_id   int not null,
    product_id int not null,
    quantity   int default 0
);



alter table users
    add constraint users_country_fk foreign key (country_code) references countries (code);
alter table orders
    add constraint orders_users_fk foreign key (user_id) references users (id);
alter table order_products
    add constraint order_products_orders_fk foreign key (order_id) references orders (id);
alter table order_products
    add constraint order_products_products_fk foreign key (product_id) references products (id);

show tables;


insert into countries (name, continent_name)
values ('saudirabia', 'Asia');

insert into users(full_name, email, gender, date_of_brith, country_code)
values ('abdulwahab alsubit', 'abdulwahabalsubit@gmail.com', 'f', '2005-10-11', 1);

insert into orders (user_id, status)
values (1, 'start');

insert into products (name, price, status)
values ('labtop', 3500, 'valid');

insert into products (name, price, status)
values ('glass', 35, 'expired');

insert into order_products (order_id, product_id, quantity)
VALUES (1, 1, 40);

update countries
set name = 'Saudi Arabia'
where code = 1;

delete
from products
where id = 2;

commit;