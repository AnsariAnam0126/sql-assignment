use coaching_class_db;
select distinct student_name from class_marks;
select distinct batch,subject from class_marks limit 9;

select student_name,subject,marks_out_of_100 from class_marks order by marks_out_of_100 desc,student_name asc;

select student_name,subject,marks_out_of_100 from class_marks where subject='maths' order by marks_out_of_100 desc limit 5;

select student_name,subject,marks_out_of_100 from class_marks order by marks_out_of_100 desc,student_name asc limit 5 offset 5;
select student_name,subject,attendance_pct from class_marks order by attendance_pct asc limit 3; 