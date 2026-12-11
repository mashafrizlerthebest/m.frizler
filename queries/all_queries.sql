select student_id, last_name, first_name, email
from student
where department_id = 1 and is_active
order by last_name, first_name;

select course_id, code, title, credits
from course
order by credits desc, code
limit 3;

select distinct exam_date
from exam
order by exam_date;

select is_active, count(*) as cnt
from student
group by is_active
order by is_active desc;

select s.last_name, s.first_name, d.short_name
from student as s
left join department as d using (department_id)
order by d.short_name nulls last, s.last_name;

select d.short_name, count(s.student_id) as students
from department as d
left join student as s using (department_id)
group by d.department_id, d.short_name
order by students desc, d.short_name;

select c.code, c.title,
       round(avg(e.grade), 2) as avg_grade,
       count(*) as exams_count
from exam as e
join course as c using (course_id)
group by c.course_id, c.code, c.title
having count(*) >= 2
order by avg_grade desc, c.code;

with summer as (
    select s.department_id, e.student_id, e.grade
    from exam as e
    join student as s using (student_id)
    where e.exam_date >= date '2025-06-01'
      and e.exam_date <  date '2025-09-01'
      and e.grade is not null
),
stats as (
    select department_id,
           avg(grade) as avg_grade,
           count(distinct student_id) as students_count
    from summer
    group by department_id
    having count(distinct student_id) >= 2
)
select d.short_name,
       round(st.avg_grade, 2) as avg_grade,
       st.students_count,
       rank() over (order by st.avg_grade desc) as place
from stats as st
join department as d using (department_id)
order by place, d.short_name;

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

select s.student_id, s.last_name, s.first_name
from student as s
left join enrollment as en using (student_id)
where en.student_id is null
order by s.last_name, s.first_name;