-- Función mínima para evitar la pausa por inactividad del plan Free.
-- No lee ni modifica tablas: solo devuelve la hora del servidor.
create or replace function public.keepalive()
returns timestamptz
language sql
stable
security invoker
set search_path = ''
as $$ select pg_catalog.now() $$;

revoke all on function public.keepalive() from public;
grant execute on function public.keepalive() to anon;
