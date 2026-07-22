-- Corre esto UNA VEZ en tu proyecto de Supabase (SQL Editor -> New query -> Run)
-- Agrega las columnas nuevas sin borrar tus datos existentes.

alter table checks
  add column if not exists cancelled boolean not null default false;

alter table custom_tasks
  add column if not exists emoji text;
