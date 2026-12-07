use coaching_class_db;
select count(*) as total_papers,sum(marks_out_of_100) as total_marks,round(avg(marks_out_of_100),2)as avg_marks,min(marks_out_of_100)as lowest_mark,
max(marks_out_of_100)as highest_mark
from class_marks;

SELECT 
    MIN(attendance_pct) AS lowest_attendance,
    MAX(attendance_pct) AS highest_attendance,
    ROUND(AVG(attendance_pct), 1) AS avg_attendance
FROM class_marks
WHERE batch = 'Evening';

select count(*)as papers_below_35 from class_marks where marks_out_of_100 <35;

select round(avg(marks_out_of_100 >=75) *100, 2) as distinction_pct from class_marks;
