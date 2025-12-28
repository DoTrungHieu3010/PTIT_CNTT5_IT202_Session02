create database Ex02;
use Ex02;

create table student (
    student_id char(10) primary key,
    full_name varchar(100) not null
);

create table subject (
    subject_id char(6) primary key,
    subject_name varchar(100) not null,
    credits int not null check (credits > 0)
);
