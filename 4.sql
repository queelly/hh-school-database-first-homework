with vac_stats as (
    select to_char(created_at, 'YYYY-MM') as month_period, count(*) cnt
    from vacancies group by 1 order by 2 desc limit 1
),
res_stats as (
    select to_char(created_at, 'YYYY-MM') as month_period, count(*) cnt
    from resumes group by 1 order by 2 desc limit 1
)
select 'Vacancies' category, month_period, cnt total
from vac_stats
union all
select 'Resumes', month_period, cnt
from res_stats;