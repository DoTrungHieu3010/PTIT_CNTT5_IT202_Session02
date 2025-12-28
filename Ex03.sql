create database Ex03;
use Ex03;

create table student (
    student_id char(10) primary key,
    full_name varchar(100) not null
);

create table subject (
    subject_id char(6) primary key,
    subject_name varchar(100) not null,
    credits int not null check (credits > 0)
);

create table enrollment (
    student_id char(10) not null,
    subject_id char(6) not null,
    enroll_date date not null,
    primary key (student_id, subject_id),
    foreign key (student_id) references student(student_id),
    foreign key (subject_id) references subject(subject_id)
);
