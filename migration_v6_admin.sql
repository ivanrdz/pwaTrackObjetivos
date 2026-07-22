-- ============================================================
-- FUNCIÓN ADMIN — solo tú (ivan.rodriguez.jaramillo@gmail.com)
-- puedes llamar esta función. Cualquier otro usuario que la
-- intente llamar recibe un error de "no autorizado".
--
-- No expone los datos de las tareas de cada quien (nombres,
-- notas, etc.) — solo el correo y el número de actividades
-- que cada usuario ha agregado.
-- ============================================================

create or replace function get_user_task_counts()
returns table(email text, task_count bigint)
language plpgsql
security definer
set search_path = public
as $$
begin
  -- Reemplaza el UUID de abajo si algún día cambias de cuenta admin.
  if auth.uid() is distinct from '80558d32-0fc2-42d3-918f-d3001f9d8adb'::uuid then
    raise exception 'No autorizado';
  end if;

  return query
    select u.email::text, count(ct.row_pk)::bigint as task_count
    from auth.users u
    left join custom_tasks ct on ct.user_id = u.id
    group by u.email
    order by task_count desc;
end;
$$;

grant execute on function get_user_task_counts() to authenticated;
