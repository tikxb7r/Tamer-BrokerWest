create table public.listings(
id uuid primary key default gen_random_uuid(),
created_at timestamptz default now(),
offer text not null check (offer in ('للبيع','للإيجار')),
type text, area text, title text not null, location text,
size int, beds int, baths int, price text not null,
descr text, specs text, features text, photos text[] default '{}'
);
create table public.admins(user_id uuid primary key references auth.users(id) on delete cascade);
alter table public.listings enable row level security;
alter table public.admins enable row level security;
create function public.is_admin() returns boolean language sql security definer set search_path=public stable
as $$ select exists(select 1 from public.admins where user_id=auth.uid()) $$;
create policy "الكل يقرأ" on public.listings for select using (true);
create policy "الأدمن يكتب" on public.listings for all to authenticated using (public.is_admin()) with check (public.is_admin());
insert into storage.buckets(id,name,public) values('photos','photos',true) on conflict do nothing;
create policy "قراءة الصور" on storage.objects for select using (bucket_id='photos');
create policy "الأدمن يرفع الصور" on storage.objects for all to authenticated using (bucket_id='photos' and public.is_admin()) with check (bucket_id='photos' and public.is_admin());
