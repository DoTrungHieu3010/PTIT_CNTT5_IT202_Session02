create database BTTH;
use BTTH;

create table Student(
	student_id char(10) primary key,
    full_name varchar(50) not null,
    date_of_birth date not null,
    gender enum('nam','nu') not null,
    profile blob not null
);

create table Subject(
	subject_id char(5) primary key,
    subject_name varchar(50) not null,
    credit_point int check(credit_point > 0),
    description varchar(100),
    profile blob not null
);

create table Register (
    student_id char(10) not null,
    subject_id char(6) not null,
    semester varchar(10) not null,
    register_date date not null,
    primary key (student_id, subject_id),
    foreign key (student_id) references Student(student_id),
    foreign key (subject_id) references Subject(subject_id),
    profile blob not null
);

alter table Student
add phone char(10);

alter table Register
modify semester int;

alter table Subject
drop column description;