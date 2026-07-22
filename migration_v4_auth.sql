-- ============================================================
-- MIGRACIÓN DE AUTENTICACIÓN — sigue los pasos EN ORDEN.
-- No corras todo de un jalón: hay pasos manuales entre medio.
-- ============================================================

-- ------------------------------------------------------------
-- PASO 1 — Corre esto primero (agrega la columna, sin romper nada)
-- ------------------------------------------------------------
alter table checks add column if not exists user_id uuid references auth.users(id);
alter table custom_tasks add column if not exists user_id uuid references auth.users(id);


-- ------------------------------------------------------------
-- PASO 2 — Después de correr el PASO 1:
--   1. Habilita Google como proveedor (ver instrucciones aparte)
--   2. Sube el código nuevo y abre tu app
--   3. Inicia sesión con Google UNA vez
--   4. Ve a Supabase -> Authentication -> Users
--   5. Copia tu "User UID" (un uuid largo)
-- ------------------------------------------------------------


-- ------------------------------------------------------------
-- PASO 3 — Reemplaza TU-UUID-AQUI por el UID que copiaste,
-- y corre esto para asignarte los datos que ya tenías guardados
-- (de antes de que existiera el login):
-- ------------------------------------------------------------
-- update checks set user_id = 'TU-UUID-AQUI' where user_id is null;
-- update custom_tasks set user_id = 'TU-UUID-AQUI' where user_id is null;


-- ------------------------------------------------------------
-- PASO 4 — Una vez que confirmes (en Table Editor) que ya NO hay
-- filas con user_id vacío, corre todo esto para cerrar la seguridad:
-- ------------------------------------------------------------
-- alter table checks alter column user_id set not null;
-- alter table checks alter column user_id set default auth.uid();
-- alter table custom_tasks alter column user_id set not null;
-- alter table custom_tasks alter column user_id set default auth.uid();

-- alter table checks drop constraint if exists checks_date_key_task_id_key;
-- alter table checks add constraint checks_user_date_task_unique unique (user_id, date_key, task_id);

-- drop policy if exists "Allow all on checks" on checks;
-- drop policy if exists "Allow all on custom_tasks" on custom_tasks;

-- create policy "Users manage own checks" on checks
--   for all using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- create policy "Users manage own custom_tasks" on custom_tasks
--   for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
