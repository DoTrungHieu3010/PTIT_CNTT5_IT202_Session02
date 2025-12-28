create database Ex01;
use Ex01;

create table class (
    class_id char(5) primary key,
    class_name varchar(50) not null,
    class_year int not null
);

create table student (
    student_id char(10) primary key,
    full_name varchar(100) not null,
    birth_date date not null,
    class_id char(5) not null,
    foreign key (class_id) references class(class_id)
);

