with pop as (
    select s.department_id, count(en.student_id) as enrollments
    from enrollment as en
    join student as s using (student_id)
    group by s.department_id
)
select d.short_name, p.enrollments
from pop as p
join department as d using (department_id)
where p.enrollments = (select max(enrollments) from pop)
order by d.short_name;