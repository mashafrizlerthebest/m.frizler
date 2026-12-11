select s.student_id, s.last_name, s.first_name
from student as s
left join enrollment as en using (student_id)
where en.student_id is null
order by s.last_name, s.first_name;