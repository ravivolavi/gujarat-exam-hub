-- Gujarat Exam Hub: Phase 1 Supabase schema
-- Run this script in Supabase SQL Editor. Never expose the service_role key in the browser.

create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  preferred_language text not null default 'gu' check (preferred_language in ('gu','en')),
  role text not null default 'student' check (role in ('student','editor','admin')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.departments (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  slug text not null unique,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.exams (
  id uuid primary key default gen_random_uuid(),
  department_id uuid references public.departments(id) on delete set null,
  name text not null,
  slug text not null unique,
  description text,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.job_notifications (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  department text,
  advertisement_number text,
  vacancies integer,
  qualification text,
  age_limit text,
  salary text,
  application_fee text,
  start_date date,
  last_date date,
  official_notification_url text,
  apply_url text,
  status text not null default 'draft' check (status in ('draft','published','closed')),
  verified_at timestamptz,
  created_by uuid references public.profiles(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- Create a profile automatically whenever a user registers.
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  insert into public.profiles (id, full_name, preferred_language)
  values (new.id, new.raw_user_meta_data ->> 'full_name', coalesce(new.raw_user_meta_data ->> 'preferred_language','gu'))
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
for each row execute procedure public.handle_new_user();

alter table public.profiles enable row level security;
alter table public.departments enable row level security;
alter table public.exams enable row level security;
alter table public.job_notifications enable row level security;

-- A student can read/update only their own profile. Role cannot be changed by a user.
drop policy if exists "Users can read own profile" on public.profiles;
create policy "Users can read own profile" on public.profiles for select to authenticated using (auth.uid() = id);
drop policy if exists "Users can update own basic profile" on public.profiles;
create policy "Users can update own basic profile" on public.profiles for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);
-- Prevent students from changing privileged fields. They may update only these columns.
revoke update on public.profiles from authenticated;
grant update (full_name, preferred_language, updated_at) on public.profiles to authenticated;

-- Public read access for published reference data.
drop policy if exists "Public can read active departments" on public.departments;
create policy "Public can read active departments" on public.departments for select using (is_active = true);
drop policy if exists "Public can read active exams" on public.exams;
create policy "Public can read active exams" on public.exams for select using (is_active = true);
drop policy if exists "Public can read published jobs" on public.job_notifications;
create policy "Public can read published jobs" on public.job_notifications for select using (status = 'published');

-- Admin/editor management policies. Role is assigned manually by the project owner in Supabase.
drop policy if exists "Editors manage departments" on public.departments;
create policy "Editors manage departments" on public.departments for all to authenticated using (exists(select 1 from public.profiles p where p.id=auth.uid() and p.role in ('admin','editor'))) with check (exists(select 1 from public.profiles p where p.id=auth.uid() and p.role in ('admin','editor')));
drop policy if exists "Editors manage exams" on public.exams;
create policy "Editors manage exams" on public.exams for all to authenticated using (exists(select 1 from public.profiles p where p.id=auth.uid() and p.role in ('admin','editor'))) with check (exists(select 1 from public.profiles p where p.id=auth.uid() and p.role in ('admin','editor')));
drop policy if exists "Editors manage jobs" on public.job_notifications;
create policy "Editors manage jobs" on public.job_notifications for all to authenticated using (exists(select 1 from public.profiles p where p.id=auth.uid() and p.role in ('admin','editor'))) with check (exists(select 1 from public.profiles p where p.id=auth.uid() and p.role in ('admin','editor')));

insert into public.departments(name,slug) values
('GPSC','gpsc'),('GSSSB','gsssb'),('GPSSB','gpssb'),('GSRTC','gsrtc'),('Gujarat Police','gujarat-police'),('Other Gujarat Recruitment','other')
on conflict (slug) do nothing;
