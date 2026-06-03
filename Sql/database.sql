/* Enter "USE {database};" to start exploring your data.
   Press Ctrl + I to try out AI-generated SQL queries or SQL rewrite using Chat2Query. */
create database student_task_manager9;

use student_task_manager9;      
                    
create table student(
student_id int primary key auto_increment,
first_name varchar(100),
last_name varchar(100),
gender varchar(20),
mobile_number varchar(20),
email varchar(100),
course_name varchar(100),
admission_date date
);

insert into student(
first_name,
last_name,
gender,
mobile_number,
email,
course_name,
admission_date
)

values(
'kajal',
'koli',
'female',
'89379845709',
'kajal@gmail.com',
'CS',
curdate()
);
 select * from student;
 
table student add admission_date date;
describe student;
alter table student drop column adminssion_date;


update student 
set
first_name ='aayansh',
gender = 'Male',
mobile_number='9829374897',
email='aayansh@gmail.com',
course_name='BCA',
admission_date=curdate()
where student_id = 2;

select database();
use student_task_manager9;
describe student;

CREATE TABLE attendance
(
	attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    attendance_date DATE,
    attendance_status VARCHAR(25),
    foreign key (student_id)
    references student(student_id)
);
select * from attendance;

show tables;

describe attendance;

create table tasks
(
task_id int primary key auto_increment,
task_name varchar(200),
task_description text,
maximum_marks int
);

insert into tasks
(
task_name,
task_description,
maximum_marks
) 
values
(
'python Assignment',
 'Basic Python Practice',
 100
 );

create  table student_tasks
(
student_task_id int primary key auto_increment,
student_id int,
task_id int,
obtained_marks int,
submission_date date,
foreign key(student_id)
references student(student_id),
foreign key (task_id)
references tasks(task_id)
);

show tables;
select * from tasks;

alter table student_tasks
add column submission_stutus varchar(50);

describe student_tasks;
alter table student_tasks
add column remarks text;

alter table student_tasks drop column submission_stutus;

alter table student_tasks
rename column submission_stutus to 
submission_status;

select * from student_tasks;

use student_task_manager9;      
                    
                    
create table users
(
user_id int primary key auto_increment,
username varchar(100),
password varchar(100),
full_name varchar(100)
);

insert into users
(
username,
password,
full_name
)
values
(
'admin',
'admin123',
'System Administator'
);

select * from users;

SHOW TABLES;

