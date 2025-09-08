create database enotes;

use enotes;

create table users(
id int primary key auto_increment,
name varchar(255),
email varchar(255),
password varchar(255),
about text
);

show tables;

select * from users;

create table notes(
noteid int primary key auto_increment,
notename varchar(255),
notecontent text,
dateofnote datetime default current_timestamp,
userid int
);

select * from notes;