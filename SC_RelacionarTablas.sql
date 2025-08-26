use tienda;


create table categoriesOK(
id_cat int primary key auto_increment,
name varchar(200)
);


create table productsOk (
id_prod int primary key auto_increment,
name varchar (200) not null,
stock int,
price decimal(8,2),
id_cat int not null,
foreign key (id_cat) references categoriesOK(id_cat)
);


insert into categoriesOk(name) values
('Bebidas'),
('Snacks'),
('Electrónica');

insert into productsok (name, stock, price, id_cat) values
('Coca-Cola', 720, 1.20, 1),
('Agua Mineral', 110, 0.80, 1),
('Cerveza', 157, 1.20, 1),
('Patatas Fritas', 952, 1.50, 2),
('Chocolate', 698, 2.00, 2),
('Kikos', 98, 0.50, 2),
('Auriculares Bluetooth', 24, 25.30, 3),
('Ratón Inalámbrico', 15, 15.20, 3),
('Cargador USB C', 6, 11.60, 3);


-- CONSULTAS


select p.name as Producto, p.price as Precio, c.name as Categoria
from productsok p
left join categoriesok c on p.id_cat = c.id_cat;


select p.name as Producto, p.stock as Stock, c.name as Categoria
from productsok p 
join categoriesok c on p.id_cat = c.id_cat
where c.name = 'Snacks';

select c.name as Categoria, sum(p.stock) as Total_Stock, count(p.id_prod) as Total_Productos
from categoriesok c
left join productsok p on c.id_cat = p.id_cat 
group by c.name;


select c.name as Categoria, p.name as Producto, p.price as Precio_€
from categoriesok c
join productsok p on c.id_cat = p.id_cat
where p.price < 6;