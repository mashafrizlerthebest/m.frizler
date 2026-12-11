select is_active, count(*) as cnt 
from student 
group by is_active 
order by is_active desc;