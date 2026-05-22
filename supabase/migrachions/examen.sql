create table public.cursos (
  id              bigserial primary key,
  nombre_curso    text not null,
  horas           numeric(8,2) not null,
  modalidad       text not null default 'online' check (modalidad in ('online','presencial')),
creado_en   timestamptz not null default now(),
actualizado timestamptz not null default now())

);