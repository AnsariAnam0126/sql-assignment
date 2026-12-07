use coaching_class_db;
select batch, count(*) as papers,round(avg(marks_out_of_100),1)as avg_marks,max(marks_out_of_100)as best_marks from class_marks group by batch order by avg_marks desc;
describe class_marks;

SELECT 
    subject,
    batch,
    COUNT(*) AS papers,
    ROUND(AVG(marks_out_of_100), 1) AS avg_marks
FROM class_marks
GROUP BY subject, batch
ORDER BY avg_marks DESC;

select subject,batch,count(*) as papers,round(avg(marks_out_of_100),1)as avg_marks from class_marks group by subject,batch having avg(marks_out_of_100) >=60 and count(*) >=3
order by avg_marks desc;
-- Number of groups removed by HAVING: 1

select batch,count(*) as papers,round(avg(attendance_pct),1) as avg_attendance from class_marks where exam_date >='2026-09-01' group by batch having avg(attendance_pct) >70
order by avg_attendance desc;

select student_name,count(*)as papers,round(avg(marks_out_of_100),1) as avg_marks ,max(marks_out_of_100)as best_marks from class_marks group by student_name having avg(marks_out_of_100) >=70
order by avg_marks desc limit 5;