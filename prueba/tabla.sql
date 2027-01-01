-- Tabla solo para la prueba. Ejecutar en el SQL Editor de Neon,
-- después de activar el inicio de sesión y la Data API.
create table if not exists prueba (
  id uuid primary key default gen_random_uuid(),
  usuario text not null default auth.user_id(),
  titulo text not null check (length(titulo) between 1 and 200),
  creado timestamptz not null default now()
);

alter table prueba enable row level security;

drop policy if exists prueba_propia on prueba;
create policy prueba_propia on prueba for all to authenticated
  using (usuario = auth.user_id())
  with check (usuario = auth.user_id());

grant usage on schema public to authenticated;
grant select, insert, delete on prueba to authenticated;

-- Para que la Data API vea la tabla nueva.
notify pgrst, 'reload schema';
