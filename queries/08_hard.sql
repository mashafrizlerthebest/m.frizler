with summer as (
    select s.department_id, e.student_id, e.grade
    from exam as e
    join student as s using (student_id)
    where e.exam_date >= date '2025-06-01'
      and e.exam_date <  date '2025-09-01'
      and e.grade is not null
),
stats as (
    select department_id, avg(grade) as avg_grade, count(distinct student_id) as students_count
    from summer
    group by department_id
    having count(distinct student_id) >= 2
)
select d.short_name, round(st.avg_grade, 2) as avg_grade, st.students_count,
       rank() over (order by st.avg_grade desc) as place
from stats as st
join department as d using (department_id)
order by place, d.short_name;