create database if not exists norma;
use norma;


-- TABLAS

create table autoresDeComic(
 id int not null auto_increment primary key ,
 first_name varchar (50) not null,
 last_name varchar (50) not null,
 birthdate date,
 register_ok date,
 register_ko date,
 modify_register date,
 paisId int,
);

alter table autoresdecomic 
add id_pais int not null;

alter table autoresdecomic  
add constraint fk_pais
foreign key  (id_pais) references paisesok(id);

create table personajesDeComic(
 id int not null auto_increment primary key ,
 nombre varchar(50) not null,
 especie varchar(50) not null,
 frase_favorita varchar(150), 
 autorId int,
);

alter table personajesdecomic 
add id_autor int not null;



alter table personajesdecomic 
add constraint fk_autor
foreign key  (id_autor) references autoresDeComic(id);


create table paisesok (
id int auto_increment primary key,
country varchar (50),
capital varchar(50),
pib int,
)


-- DATOS


insert into paisesok (country, capital, pib) values
('Éire', 'Baile Átha Cliath', 106059),
('Montserrat', 'Plymouth', 16199),
('Tuvalu', 'Funafuti', 6001),
('Islas Marshall', 'Majuro', 6711),
('Palestina', 'Jersualen', 3396);

insert into personajesdecomic (nombre, especie) values 
('Nomad - Steve Rogers', 'Human'),
('Gamora Zen Whoberi Ben Titan', 'Zen-Whoberian'),
('Valeria Richards/von Doom', 'Mutant'),
('White Phoenix - Jean Grey', 'Primal Force/Mutant'),
('Scarlet Witch - Wanda Maximoff', 'Mutant');


-- CONSULTAS SIMPLES

update personajesdecomic set frase_favorita = 'You break the rules and become a hero. I do it, I become the enemy. That doesn’t seem fair.' where id = 5;

update personajesdecomic set frase_favorita = 'Jean is only the house where I live' where nombre = 'White Phoenix - Jean Grey';

delete from personajesdecomic where frase_favorita = 'You break the rules and become a hero. I do it, I become the enemy. That doesn’t seem fair.';

delete from personajesdecomic where id between 6 and 10;


-- CONSULTAS ELABORADAS

select c.nombre as personaje, 
       c.especie, 
       concat(a.first_name, ' ', a.last_name) as autor, 
       p.country as pais
from personajesdecomic c
join autoresdecomic a on c.id_autor = a.id
join paisesok p on a.id_pais = p.id;



select concat(a.first_name, ' ', a.last_name) as autor, 
       p.country as pais, 
       count(c.id) as total_personajes
from autoresdecomic a
left join personajesdecomic c on a.id = c.id_autor
join paisesok p on a.id_pais = p.id
group by a.id;




















