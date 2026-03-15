select 
    v.id, 
    v.title, 
    count(r.id) responses_in_first_week
from vacancies v
join responses r on v.id = r.vacancy_id
where r.created_at >= v.created_at 
  and r.created_at <= v.created_at + interval '7 days'
group by v.id, v.title
having count(r.id) > 5
order by responses_in_first_week desc;