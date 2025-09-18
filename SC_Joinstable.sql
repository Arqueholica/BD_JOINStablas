create database if not exists supernatural;
use supernatural;


-- TABLAS --


create table places(
place_code varchar (255) primary key,
place_name varchar (255),
place_region varchar(255),
place_type varchar (255)
);


create table monsters(
monster_code varchar(255) primary key,
monster_species varchar(150),
threat_level enum('low','medium','high','apocalyptic','good Lord'),
lair_place varchar (255),
killing_method longtext,
foreign key (lair_place) references places(place_code)
)

create table characters(
character_code varchar (255) primary key,
character_name varchar(255),
base_place varchar(255),
best_kill varchar (255),
foreign key (base_place) references places(place_code),
foreign key (best_kill) references monsters(monster_code)
)


-- DATOS --


insert into places (place_code, place_name, place_region, place_type) values
('pike_town','Pike Creek','Delaware','town'),
('letters_bunker','Men of Letters Bunker','Kansas','bunker'),
('stull_cem','Stull Cemetery','Kansas','cemetery'),
('frontier_motel', null,'Nebraska','motel'),
('sioux_falls','Sioux Falls',null,null);


insert into monsters (monster_code, monster_species, threat_level, lair_place, killing_method) values
('lev_001','Leviathan','apocalyptic', 'pike_town','borax and decapitation'),
('vamp_012','Vampire','high','sioux_falls','decapitation'),
('demon_003','Demon','high',null,null),
('angel_004','Fallen Angel','good Lord','stull_cem','archangel blade'),
('shifter_009','Shapeshifter',null,'frontier_motel','silver');


insert into characters (character_code, character_name, base_place, best_kill) values
('dean','Dean Winchester','stull_cem','demon_003'),
('sam','Sam Winchester','letters_bunker','angel_004'),
('castiel','Castiel',null,'lev_001'),
('rowena','Rowena MacLeod',null,'vamp_012'),
('gabe',null,'sioux_falls','shifter_009');


-- CONSULTAS INNER JOIN, LEFT JOIN y RIGHT JOIN -- 



select c.character_name as Name,
       pb.place_name as Base,
       m.monster_species as Monster, pl.place_name as Lair
from characters c
left join places  pb on pb.place_code = c.base_place
left join monsters m  on m.monster_code = c.best_kill
left join places  pl on pl.place_code = m.lair_place
order by c.character_code asc;



select c.character_code as NickName,
       m.monster_species as Monster, m.threat_level as Threat, m.killing_method as WeaponOfChoice,
       p.place_name as Lair, p.place_region as Region, p.place_type as LairType
from characters c
inner join monsters m on m.monster_code = c.best_kill
inner join places   p on p.place_code   = m.lair_place;




select c.character_name as Name,
       m.monster_species as BestKill, pl.place_name as Lair
from characters c
left join monsters m on m.monster_code = c.best_kill
left join places  pl on pl.place_code   = m.lair_place
where c.character_name like '%e%';




select p.place_region as Region,
       count(m.monster_code) as LairCOunt,
       group_concat(distinct m.monster_species order by m.monster_species separator ', ') as species
from places p
left join monsters m on m.lair_place = p.place_code
group by p.place_region
having count(m.monster_code) >= 1
order by LairCOunt desc, p.place_region asc;





select p.place_name as Place, p.place_region as Region, p.place_type as LairType,
       m.monster_species as Monster, m.threat_level as Threat
from monsters m
right join places p on p.place_code = m.lair_place
order by p.place_code asc, m.monster_species asc;













