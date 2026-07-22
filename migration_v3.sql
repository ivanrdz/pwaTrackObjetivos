-- Corre esto UNA VEZ en tu proyecto de Supabase (SQL Editor -> New query -> Run)
-- Agrega la columna de notas por actividad, sin borrar tus datos existentes.

alter table checks
  add column if not exists note text;
