select 
    a.name as region_name,
    round(avg(v.compensation_from)) average_from,
    round(avg(v.compensation_to)) average_to,
    round(avg((coalesce(v.compensation_from, v.compensation_to) + coalesce(v.compensation_to, v.compensation_from)) / 2.0)) avg_total
from vacancies v
join areas a on v.area_id = a.id
group by a.name
order by avg_total desc;