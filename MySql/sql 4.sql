create database coaching_class_db;
use coaching_class_db;
create table class_marks(
mark_id int primary key,
student_name varchar(255),
batch varchar(255),
subject varchar(255),
marks_out_of_100 int,
attendance_pct int,
exam_date date);
desc class_marks;
insert into class_marks(mark_id,student_name,batch,subject,marks_out_of_100,attendance_pct,exam_date)values
(1, 'Aarav', 'Morning', 'Maths', 88, 95, '2026-08-12'),
(2, 'Aarav', 'Morning', 'Science', 92, 95, '2026-09-10'),
(3, 'Aarav', 'Morning', 'English', 85, 95, '2026-10-05'),
(4, 'Ananya', 'Morning', 'Maths', 76, 88, '2026-08-12'),
(5, 'Ananya', 'Morning', 'Science', 81, 88, '2026-09-10'),
(6, 'Ananya', 'Morning', 'English', 79, 88, '2026-10-05'),
(7, 'Ashwin', 'Morning', 'Maths', 45, 72, '2026-08-12'),
(8, 'Ashwin', 'Morning', 'Science', 52, 72, '2026-09-10'),
(9, 'Ashwin', 'Morning', 'English', 60, 72, '2026-10-05'),
(10, 'Rohan', 'Morning', 'Maths', 68, 82, '2026-08-12'),
(11, 'Rohan', 'Morning', 'Science', 74, 82, '2026-09-10'),
(12, 'Rohan', 'Morning', 'English', 71, 82, '2026-10-05'),

-- Evening Batch (3 students: Aisha, Karan, Meera)
(13, 'Aisha', 'Evening', 'Maths', 91, 96, '2026-08-18'),
(14, 'Aisha', 'Evening', 'Science', 95, 96, '2026-09-15'),
(15, 'Aisha', 'Evening', 'English', 89, 96, '2026-10-12'),
(16, 'Karan', 'Evening', 'Maths', 34, 65, '2026-08-18'),
(17, 'Karan', 'Evening', 'Science', 48, 65, '2026-09-15'),
(18, 'Karan', 'Evening', 'English', 55, 65, '2026-10-12'),
(19, 'Meera', 'Evening', 'Maths', 72, 84, '2026-08-18'),
(20, 'Meera', 'Evening', 'Science', 65, 84, '2026-09-15'),
(21, 'Meera', 'Evening', 'English', 78, 84, '2026-10-12'),




(22, 'Nisha', 'Weekend', 'Maths', 82, 91, '2026-08-22'),
(23, 'Nisha', 'Weekend', 'Science', 86, 91, '2026-09-20'),
(24, 'Nisha', 'Weekend', 'English', 80, 91, '2026-10-18'),
(25, 'Dev', 'Weekend', 'Maths', 28, 58, '2026-08-22'),
(26, 'Dev', 'Weekend', 'Science', 40, 58, '2026-09-20'),
(27, 'Dev', 'Weekend', 'English', 50, 58, '2026-10-18'),
(28, 'Suresh', 'Weekend', 'Maths', 64, 79, '2026-08-22'),
(29, 'Suresh', 'Weekend', 'Science', 70, 79, '2026-09-20'),
(30, 'Suresh', 'Weekend', 'English', 67, 79, '2026-10-18');
select * from class_marks;

select student_name,subject,marks_out_of_100 from class_marks where student_name like 'A%' or student_name like '%sh%';
select student_name,subject,marks_out_of_100 from class_marks where student_name like '_____';
select mark_id,student_name,marks_out_of_100 from class_marks where marks_out_of_100 between 60 and 80 and exam_date between'2026-09-01' and '2026-09-30';
select * from class_marks where subject in('maths','science')and batch in('morning','weekend')and marks_out_of_100 >=75; 
