-- Ganti EMAIL_ADMIN@gmail.com (3 tempat) dengan email Google kamu, lalu jalankan di SQL Editor
create table public.games (
  id bigint generated always as identity primary key,
  title text not null unique,
  genre text not null,
  description text not null default '',
  url text not null default '',
  cover text not null default '',
  html text not null default '',
  created_at timestamptz not null default now()
);
alter table public.games enable row level security;
grant select on public.games to anon, authenticated;
grant insert, delete on public.games to authenticated;

create policy "semua boleh melihat" on public.games for select to anon, authenticated using (true);
create policy "admin menambah" on public.games for insert to authenticated
  with check ((select auth.jwt() ->> 'email') = 'direcoterano@gmail.com');
create policy "admin menghapus" on public.games for delete to authenticated
  using ((select auth.jwt() ->> 'email') = 'direcoterano@gmail.com');
