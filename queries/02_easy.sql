select course_id, code, title, credits 
from course 
order by credits desc, code 
limit 3;