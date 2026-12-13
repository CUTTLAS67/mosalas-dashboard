-- در SQL Editor پروژه Supabase اجرا کنید.
create table if not exists public.service_links (
 id uuid primary key default gen_random_uuid(),
 name text not null,
 url text not null,
 category text not null default 'سایر',
 icon text not null default '🔗',
 created_at timestamptz not null default now()
);
alter table public.service_links enable row level security;
create policy "Public read links" on public.service_links for select to anon,authenticated using (true);
create policy "Signed-in insert links" on public.service_links for insert to authenticated with check (true);
create policy "Signed-in update links" on public.service_links for update to authenticated using (true) with check (true);
create policy "Signed-in delete links" on public.service_links for delete to authenticated using (true);
insert into public.service_links(name,url,category,icon) values
('سامانه ثنا','https://sana.adliran.ir','خدمات قضایی','⚖️'),
('سامانه سخا','https://sakha.epolice.ir','خدمات خودرو','🚘'),
('کالابرگ الکترونیکی','https://hemayat.sfara.ir','یارانه و معیشت','🛒'),
('پنجره ملی خدمات دولت','https://my.gov.ir','خدمات دولتی','🏛️'),
('املاک و اسکان','https://amlak.mrud.ir','خدمات ملکی','🏠'),
('ثبت من','https://my.ssaa.ir','خدمات دولتی','📑');