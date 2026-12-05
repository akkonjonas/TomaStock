-- =========================================================
--  Faltas y Pedidos · instalación en un proyecto EXISTENTE
--  Crea SOLO cosas con prefijo "fyp_". No borra ni modifica
--  ninguna tabla, política ni dato que ya tengas.
--  Se puede correr más de una vez sin problema.
--  Dónde: Supabase → SQL Editor → New query → pegar → Run
-- =========================================================

-- 1) Tabla única de la app (usuarios, artículos, conteos, historial, ajustes)
create table if not exists public.fyp_docs (
  col        text        not null,   -- colección: usuarios, articulos, conteo, historial, ajustes, proveedores
  id         text        not null,   -- id del documento dentro de la colección
  data       jsonb       not null,   -- contenido
  updated_at timestamptz not null default now(),
  primary key (col, id)
);

-- 2) Seguridad a nivel de fila: activada, con permisos SOLO para esta tabla
alter table public.fyp_docs enable row level security;

do $$
begin
  if not exists (select 1 from pg_policies where schemaname='public' and tablename='fyp_docs' and policyname='fyp_leer') then
    create policy fyp_leer      on public.fyp_docs for select using (true);
  end if;
  if not exists (select 1 from pg_policies where schemaname='public' and tablename='fyp_docs' and policyname='fyp_crear') then
    create policy fyp_crear     on public.fyp_docs for insert with check (true);
  end if;
  if not exists (select 1 from pg_policies where schemaname='public' and tablename='fyp_docs' and policyname='fyp_modificar') then
    create policy fyp_modificar on public.fyp_docs for update using (true) with check (true);
  end if;
  if not exists (select 1 from pg_policies where schemaname='public' and tablename='fyp_docs' and policyname='fyp_borrar') then
    create policy fyp_borrar    on public.fyp_docs for delete using (true);
  end if;
end $$;

grant select, insert, update, delete on public.fyp_docs to anon, authenticated;

-- 3) Tiempo real: que los cambios lleguen al instante a todos los celulares
do $$
begin
  if not exists (select 1 from pg_publication_tables
                 where pubname='supabase_realtime' and schemaname='public' and tablename='fyp_docs') then
    alter publication supabase_realtime add table public.fyp_docs;
  end if;
end $$;

-- Listo. Para ver los datos: Table Editor → fyp_docs
