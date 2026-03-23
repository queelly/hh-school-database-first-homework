drop table if exists responses cascade;
drop table if exists resumes cascade;
drop table if exists vacancies cascade;
drop table if exists employment_types cascade;
drop table if exists specializations cascade;
drop table if exists areas cascade;

create table areas (
    id serial primary key,
    name text not null
);

create table specializations (
    id serial primary key,
    name text not null
);

create table employment_types (
    id serial primary key,
    name varchar(50) not null
);

create table vacancies (
    id serial primary key,
    title text not null,
    description text,
    area_id integer references areas(id),
    specialization_id integer references specializations(id),
    compensation_from integer,
    compensation_to integer,
    employment_type_id integer references employment_types(id),
    created_at timestamp default current_timestamp
);

create table resumes (
    id serial primary key,
    title text not null,
    specialization_id integer references specializations(id),
    area_id integer references areas(id),
    created_at timestamp default current_timestamp
);

create table responses (
    id serial primary key,
    vacancy_id integer references vacancies(id),
    resume_id integer references resumes(id),
    created_at timestamp default current_timestamp
);