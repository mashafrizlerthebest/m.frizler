select c.code, c.title, round(avg(e.grade), 2) as avg_grade, count(*) as exams_count 
from exam as e 
join course as c using (course_id) 
group by c.course_id, c.code, c.title 
having count(*) >= 2 
order by avg_grade desc, c.code;