-- BRILZO Supabase starter schema
-- Run in Supabase SQL Editor. Never put service_role keys in frontend code.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  preferred_exam text check (preferred_exam in ('NEET','CLAT')),
  avatar_url text,
  created_at timestamptz not null default now()
);
create table if not exists public.enrollments (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete cascade,
  full_name text not null,
  email text not null,
  phone text,
  city text,
  course text check (course in ('NEET','CLAT','GOV EXAM','TEACHING')),
  payment_status text not null default 'pending' check (payment_status in ('pending','verified','rejected')),
  created_at timestamptz not null default now()
);
create table if not exists public.subjects (
  id uuid primary key default gen_random_uuid(),
  exam text not null check (exam in ('NEET','CLAT')),
  name text not null,
  sort_order int not null default 0,
  unique(exam,name)
);
create table if not exists public.topics (
  id uuid primary key default gen_random_uuid(),
  subject_id uuid not null references public.subjects(id) on delete cascade,
  title text not null,
  syllabus_weightage numeric not null default 0,
  sort_order int not null default 0,
  unique(subject_id,title)
);
create table if not exists public.subtopics (
  id uuid primary key default gen_random_uuid(),
  topic_id uuid not null references public.topics(id) on delete cascade,
  title text not null,
  notes_md text not null default '',
  sort_order int not null default 0
);
create table if not exists public.questions (
  id uuid primary key default gen_random_uuid(),
  subtopic_id uuid references public.subtopics(id) on delete set null,
  exam text not null check (exam in ('NEET','CLAT')),
  subject text not null,
  topic text not null,
  question_text text not null,
  options jsonb not null check (jsonb_typeof(options)='array' and jsonb_array_length(options)=4),
  correct_index int not null check (correct_index between 0 and 3),
  explanation text not null default '',
  source_type text not null default 'FAQ' check (source_type in ('PYQ','PYQ-style','FAQ','Practice')),
  source_year int,
  verified boolean not null default false,
  created_at timestamptz not null default now()
);
create table if not exists public.practice_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  exam text not null check (exam in ('NEET','CLAT')),
  subject text not null,
  topic text not null,
  attempted int not null default 0,
  correct int not null default 0,
  accuracy numeric not null default 0,
  weightage numeric not null default 0,
  created_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
alter table public.enrollments enable row level security;
alter table public.subjects enable row level security;
alter table public.topics enable row level security;
alter table public.subtopics enable row level security;
alter table public.questions enable row level security;
alter table public.practice_attempts enable row level security;

create policy "profile read own" on public.profiles for select to authenticated using (auth.uid()=id);
create policy "profile insert own" on public.profiles for insert to authenticated with check (auth.uid()=id);
create policy "profile update own" on public.profiles for update to authenticated using (auth.uid()=id) with check (auth.uid()=id);
create policy "enrollment read own" on public.enrollments for select to authenticated using (auth.uid()=user_id);
create policy "enrollment insert own" on public.enrollments for insert to authenticated with check (auth.uid()=user_id);
create policy "published subjects readable" on public.subjects for select to anon,authenticated using (true);
create policy "topics readable" on public.topics for select to anon,authenticated using (true);
create policy "subtopics readable" on public.subtopics for select to anon,authenticated using (true);
create policy "verified questions readable" on public.questions for select to anon,authenticated using (verified=true);
create policy "attempts read own" on public.practice_attempts for select to authenticated using (auth.uid()=user_id);
create policy "attempts insert own" on public.practice_attempts for insert to authenticated with check (auth.uid()=user_id);

create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path=public as $$
begin
  insert into public.profiles(id,full_name)
  values(new.id, coalesce(new.raw_user_meta_data->>'full_name',''))
  on conflict (id) do nothing;
  return new;
end; $$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
for each row execute procedure public.handle_new_user();

-- Admin publishing: implement an admin role/claim and admin-only INSERT/UPDATE/DELETE policies
-- before enabling a content editor. Do not make all authenticated users content admins.
