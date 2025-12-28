create database Ex04;
use Ex04;

create table teacher (
    teacher_id char(10) primary key,
    full_name varchar(50) not null,
    email varchar(50) not null unique
);

create table subject (
    subject_id char(6) primary key,
    subject_name varchar(100) not null,
    credits int not null check (credits > 0)
);

alter table subject
add teacher_id char(10) not null;

alter table subject
add constraint fk_subject_teacher
foreign key (teacher_id) references teacher(teacher_id);

