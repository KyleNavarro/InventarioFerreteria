-- AppInventory · esquema de Supabase
-- Cada tabla guarda el registro completo de la app en `data` (jsonb).
-- Las demás columnas se calculan solas desde `data` para poder leer y filtrar en el panel de Supabase.
-- Sólo las cuentas listadas en `app_duenos` pueden leer o escribir.

create table if not exists public.app_duenos (
  user_id uuid primary key references auth.users(id) on delete cascade,
  creado timestamptz not null default now()
);

create or replace function public.es_dueno() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.app_duenos where user_id = auth.uid());
$$;

create table if not exists public.productos (
  id text primary key,
  data jsonb not null,
  nombre text generated always as (data->>'nombre') stored,
  unidad text generated always as (data->>'unidad') stored,
  existencia numeric generated always as ((data->>'existencia')::numeric) stored,
  costo numeric generated always as ((data->>'costo')::numeric) stored,
  precio numeric generated always as ((data->>'precio')::numeric) stored,
  minimo numeric generated always as ((data->>'minimo')::numeric) stored,
  actualizado timestamptz not null default now()
);

create table if not exists public.movimientos (
  id text primary key,
  data jsonb not null,
  dia text generated always as (data->>'dia') stored,
  producto_id text generated always as (data->>'pid') stored,
  tipo text generated always as (data->>'tipo') stored,
  cantidad numeric generated always as ((data->>'cantidad')::numeric) stored,
  nota text generated always as (data->>'nota') stored,
  actualizado timestamptz not null default now()
);

create table if not exists public.ventas (
  id text primary key,
  data jsonb not null,
  numero integer generated always as ((data->>'n')::integer) stored,
  dia text generated always as (data->>'dia') stored,
  total numeric generated always as ((data->>'total')::numeric) stored,
  costo numeric generated always as ((data->>'costo')::numeric) stored,
  pago text generated always as (data->>'pago') stored,
  anulada boolean generated always as (coalesce((data->>'anulada')::boolean, false)) stored,
  actualizado timestamptz not null default now()
);

create table if not exists public.compras (
  id text primary key,
  data jsonb not null,
  numero integer generated always as ((data->>'n')::integer) stored,
  dia text generated always as (data->>'dia') stored,
  proveedor text generated always as (data->>'proveedor') stored,
  total numeric generated always as ((data->>'total')::numeric) stored,
  pago text generated always as (data->>'pago') stored,
  anulada boolean generated always as (coalesce((data->>'anulada')::boolean, false)) stored,
  actualizado timestamptz not null default now()
);

create table if not exists public.caja (
  id text primary key,
  data jsonb not null,
  dia text generated always as (data->>'dia') stored,
  categoria text generated always as (data->>'categoria') stored,
  motivo text generated always as (data->>'motivo') stored,
  valor numeric generated always as ((data->>'valor')::numeric) stored,
  actualizado timestamptz not null default now()
);

create table if not exists public.cierres (
  id text primary key,
  data jsonb not null,
  esperado numeric generated always as ((data->>'esperado')::numeric) stored,
  contado numeric generated always as ((data->>'contado')::numeric) stored,
  diferencia numeric generated always as ((data->>'diferencia')::numeric) stored,
  actualizado timestamptz not null default now()
);

-- Registros de la antigua sección Servicios (sólo historial; la app ya no la muestra).
create table if not exists public.servicios (
  id text primary key,
  data jsonb not null,
  dia text generated always as (data->>'dia') stored,
  costo numeric generated always as ((data->>'costo')::numeric) stored,
  actualizado timestamptz not null default now()
);

create table if not exists public.config (
  id text primary key,
  data jsonb not null,
  actualizado timestamptz not null default now()
);

create index if not exists movimientos_producto_idx on public.movimientos (producto_id);
create index if not exists ventas_dia_idx on public.ventas (dia);

-- Seguridad: nadie anónimo; sólo dueños.
do $$
declare t text;
begin
  foreach t in array array['app_duenos','productos','movimientos','ventas','compras','caja','cierres','servicios','config'] loop
    execute format('alter table public.%I enable row level security', t);
    execute format('revoke all on public.%I from anon', t);
    execute format('drop policy if exists solo_duenos on public.%I', t);
  end loop;
  foreach t in array array['productos','movimientos','ventas','compras','caja','cierres','servicios','config'] loop
    execute format('grant select, insert, update, delete on public.%I to authenticated', t);
    execute format('create policy solo_duenos on public.%I for all to authenticated using (public.es_dueno()) with check (public.es_dueno())', t);
  end loop;
end $$;
revoke all on public.app_duenos from authenticated;

-- Carga todo de una vez (sin el límite de 1000 filas de la API).
create or replace function public.app_load() returns jsonb
language plpgsql stable security invoker set search_path = public as $$
begin
  if not public.es_dueno() then raise exception 'Esta cuenta no tiene acceso a AppInventory' using errcode = '42501'; end if;
  return jsonb_build_object(
    'productos',   coalesce((select jsonb_agg(data) from public.productos), '[]'),
    'movimientos', coalesce((select jsonb_agg(data) from public.movimientos), '[]'),
    'ventas',      coalesce((select jsonb_agg(data) from public.ventas), '[]'),
    'compras',     coalesce((select jsonb_agg(data) from public.compras), '[]'),
    'caja',        coalesce((select jsonb_agg(data) from public.caja), '[]'),
    'cierres',     coalesce((select jsonb_agg(data) from public.cierres), '[]'),
    'servicios',   coalesce((select jsonb_agg(data) from public.servicios), '[]'),
    'config',      (select data from public.config where id = 'config')
  );
end $$;

-- Guarda varios cambios en una sola transacción: o se guardan todos o ninguno.
-- ops = [{"s": "ventas", "put": {...}}, {"s": "productos", "del": "id"}, ...]
create or replace function public.app_commit(ops jsonb) returns void
language plpgsql security invoker set search_path = public as $$
declare o jsonb; t text;
begin
  if not public.es_dueno() then raise exception 'Esta cuenta no tiene acceso a AppInventory' using errcode = '42501'; end if;
  for o in select * from jsonb_array_elements(ops) loop
    t := o->>'s';
    if t is null or t not in ('productos','movimientos','ventas','compras','caja','cierres','servicios','config') then
      raise exception 'Tabla no válida: %', t;
    end if;
    if o ? 'put' then
      if coalesce(o->'put'->>'id', '') = '' then raise exception 'Registro sin id en %', t; end if;
      execute format('insert into public.%I (id, data) values ($1, $2) on conflict (id) do update set data = excluded.data, actualizado = now()', t)
        using o->'put'->>'id', o->'put';
    elsif o ? 'del' then
      execute format('delete from public.%I where id = $1', t) using o->>'del';
    end if;
  end loop;
end $$;

-- Reemplaza TODO por una copia de seguridad (restaurar / subir datos del navegador).
create or replace function public.app_replace(datos jsonb) returns void
language plpgsql security invoker set search_path = public as $$
declare t text; x jsonb;
begin
  if not public.es_dueno() then raise exception 'Esta cuenta no tiene acceso a AppInventory' using errcode = '42501'; end if;
  foreach t in array array['productos','movimientos','ventas','compras','caja','cierres','servicios','config'] loop
    execute format('delete from public.%I where true', t);
  end loop;
  foreach t in array array['productos','movimientos','ventas','compras','caja','cierres','servicios'] loop
    for x in select * from jsonb_array_elements(coalesce(datos->t, '[]')) loop
      execute format('insert into public.%I (id, data) values ($1, $2) on conflict (id) do update set data = excluded.data', t) using x->>'id', x;
    end loop;
  end loop;
  if datos ? 'config' and jsonb_typeof(datos->'config') = 'object' then
    insert into public.config (id, data) values ('config', datos->'config');
  end if;
end $$;

revoke all on function public.app_load() from public, anon;
revoke all on function public.app_commit(jsonb) from public, anon;
revoke all on function public.app_replace(jsonb) from public, anon;
revoke all on function public.es_dueno() from public, anon;
grant execute on function public.app_load() to authenticated;
grant execute on function public.app_commit(jsonb) to authenticated;
grant execute on function public.app_replace(jsonb) to authenticated;
grant execute on function public.es_dueno() to authenticated;

-- Consulta mínima para mantener el proyecto activo (la usa .github/workflows/mantener-supabase-activo.yml).
-- No lee ningún dato: sólo devuelve la hora del servidor.
create or replace function public.ping() returns timestamptz
language sql stable as $$ select now(); $$;
revoke all on function public.ping() from public;
grant execute on function public.ping() to anon, authenticated;
