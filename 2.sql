truncate responses, resumes, vacancies, employment_types, specializations, areas restart identity cascade;

insert into areas (name) values 
('Москва'), ('Санкт-Петербург'), ('Новосибирск'), ('Екатеринбург'), ('Казань'), 
('Нижний Новгород'), ('Челябинск'), ('Самара'), ('Омск'), ('Ростов-на-Дону');

insert into specializations (name) values 
('Программист'), ('Уборщик'), ('Стоматолог'), ('Водитель'), ('Менеджер по продажам'), 
('Повар'), ('Бухгалтер'), ('Аналитик'), ('Курьер'), ('Преподаватель');

insert into employment_types (name) values ('Полная занятость'), ('Частичная занятость'), ('Удаленка');

insert into vacancies (title, area_id, specialization_id, compensation_from, compensation_to, created_at)
select 
    'Вакансия: ' || (select name from specializations order by random() limit 1),
    (floor(random() * 10) + 1)::int, 
    (floor(random() * 10) + 1)::int,
    (random() * 40000 + 20000)::int,
    (random() * 150000 + 60000)::int,
    timestamp '2016-01-01' + (random() * (timestamp '2026-12-31' - timestamp '2016-01-01'))
from generate_series(1, 10000) i;

insert into resumes (title, specialization_id, area_id, created_at)
select 
    'Резюме: ' || (select name from specializations order by random() limit 1),
    (floor(random() * 10) + 1)::int,
    (floor(random() * 10) + 1)::int,
    timestamp '2016-01-01' + (random() * (timestamp '2026-12-31' - timestamp '2016-01-01'))
from generate_series(1, 100000) i;

insert into responses (vacancy_id, resume_id, created_at)
select 
    v.id,
    r.id,
    v.created_at + interval '1 day'
from (select id, created_at from vacancies limit 5000) v
join (select id from resumes limit 5000) r on v.id = r.id;

insert into responses (vacancy_id, resume_id, created_at)
select 
    v.id,
    r.id,
    v.created_at + interval '2 hours'
from (select id, created_at from vacancies limit 100) v
cross join (select id from resumes order by random() limit 10) r;