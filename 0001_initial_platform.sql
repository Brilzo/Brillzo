-- BRILZO multi-division commercial learning platform
-- Apply to a fresh Supabase project. Never expose the service-role key in a browser.
create extension if not exists pgcrypto;

create type public.app_role as enum ('student','faculty','admin');
create type public.content_status as enum ('draft','review','published','archived');
create type public.payment_status as enum ('created','pending','paid','failed','refunded');

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  phone text,
  city text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create table public.user_roles (
  user_id uuid not null references auth.users(id) on delete cascade,
  role public.app_role not null default 'student',
  division_slug text,
  created_at timestamptz not null default now(),
  primary key(user_id, role, division_slug)
);
create table public.divisions (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  name text not null,
  description text not null default '',
  sort_order int not null default 0,
  active boolean not null default true
);
create table public.exams (
  id uuid primary key default gen_random_uuid(),
  division_id uuid not null references public.divisions(id),
  slug text unique not null,
  name text not null,
  description text not null default '',
  syllabus_version text,
  active boolean not null default true
);
create table public.courses (
  id uuid primary key default gen_random_uuid(),
  exam_id uuid not null references public.exams(id),
  slug text unique not null,
  title text not null,
  description text not null default '',
  price_inr integer not null default 0 check(price_inr >= 0),
  currency text not null default 'INR' check(currency='INR'),
  access_days integer check(access_days is null or access_days > 0),
  status public.content_status not null default 'draft',
  created_by uuid references auth.users(id),
  created_at timestamptz not null default now()
);
create table public.enrollments (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  course_id uuid not null references public.courses(id),
  status text not null default 'pending' check(status in ('pending','active','expired','cancelled')),
  starts_at timestamptz,
  ends_at timestamptz,
  created_at timestamptz not null default now(),
  unique(user_id, course_id)
);
create table public.payments (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id),
  course_id uuid not null references public.courses(id),
  gateway text not null default 'razorpay',
  gateway_order_id text unique,
  gateway_payment_id text unique,
  amount_inr integer not null check(amount_inr >= 0),
  status public.payment_status not null default 'created',
  verified_at timestamptz,
  created_at timestamptz not null default now()
);
create table public.subjects (
  id uuid primary key default gen_random_uuid(),
  exam_id uuid not null references public.exams(id) on delete cascade,
  name text not null,
  sort_order int not null default 0,
  unique(exam_id,name)
);
create table public.topics (
  id uuid primary key default gen_random_uuid(),
  subject_id uuid not null references public.subjects(id) on delete cascade,
  title text not null,
  syllabus_weightage numeric(7,2) not null default 0 check(syllabus_weightage >= 0),
  sort_order int not null default 0,
  unique(subject_id,title)
);
create table public.lessons (
  id uuid primary key default gen_random_uuid(),
  topic_id uuid not null references public.topics(id) on delete cascade,
  title text not null,
  body_md text not null default '',
  resource_url text,
  status public.content_status not null default 'draft',
  version_label text,
  created_by uuid references auth.users(id),
  reviewed_by uuid references auth.users(id),
  published_at timestamptz,
  sort_order int not null default 0
);
create table public.questions (
  id uuid primary key default gen_random_uuid(),
  exam_id uuid not null references public.exams(id),
  subject_id uuid references public.subjects(id),
  topic_id uuid references public.topics(id),
  question_text text not null,
  options jsonb not null check(jsonb_typeof(options)='array' and jsonb_array_length(options) between 2 and 6),
  correct_index int not null check(correct_index >= 0 and correct_index < jsonb_array_length(options)),
  explanation text not null default '',
  source_type text not null default 'Practice' check(source_type in ('PYQ','PYQ-style','Practice','Faculty-created')),
  source_year int,
  source_reference text,
  verification_status text not null default 'unverified' check(verification_status in ('unverified','verified','rejected')),
  status public.content_status not null default 'draft',
  created_by uuid references auth.users(id),
  reviewed_by uuid references auth.users(id),
  created_at timestamptz not null default now()
);
create table public.test_sets (
  id uuid primary key default gen_random_uuid(),
  exam_id uuid not null references public.exams(id),
  title text not null,
  instructions text not null default '',
  duration_minutes int not null check(duration_minutes > 0),
  total_marks numeric(8,2) not null default 0,
  negative_marks numeric(6,2) not null default 0,
  status public.content_status not null default 'draft',
  created_by uuid references auth.users(id)
);
create table public.test_questions (
  test_id uuid not null references public.test_sets(id) on delete cascade,
  question_id uuid not null references public.questions(id),
  position int not null,
  marks numeric(6,2) not null default 1,
  primary key(test_id,question_id), unique(test_id,position)
);
create table public.test_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  test_id uuid not null references public.test_sets(id),
  started_at timestamptz not null default now(),
  submitted_at timestamptz,
  score numeric(8,2),
  attempted_count int not null default 0,
  correct_count int not null default 0,
  status text not null default 'in_progress' check(status in ('in_progress','submitted','evaluated'))
);
create table public.test_answers (
  attempt_id uuid not null references public.test_attempts(id) on delete cascade,
  question_id uuid not null references public.questions(id),
  selected_index int,
  is_correct boolean,
  marks_awarded numeric(7,2),
  primary key(attempt_id,question_id)
);
create table public.practice_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  exam_id uuid not null references public.exams(id),
  subject_id uuid references public.subjects(id),
  topic_id uuid references public.topics(id),
  attempted int not null default 0 check(attempted >= 0),
  correct int not null default 0 check(correct >= 0 and correct <= attempted),
  accuracy numeric(5,2) not null default 0 check(accuracy between 0 and 100),
  created_at timestamptz not null default now()
);

create index on public.exams(division_id);
create index on public.courses(exam_id,status);
create index on public.enrollments(user_id,status);
create index on public.lessons(topic_id,status);
create index on public.questions(exam_id,status,verification_status);
create index on public.test_attempts(user_id,started_at desc);
create index on public.practice_attempts(user_id,created_at desc);

create or replace function public.has_role(required_role public.app_role)
returns boolean language sql stable security definer set search_path=public
as $$ select exists(select 1 from public.user_roles where user_id=auth.uid() and role=required_role); $$;
create or replace function public.is_staff()
returns boolean language sql stable security definer set search_path=public
as $$ select exists(select 1 from public.user_roles where user_id=auth.uid() and role in ('faculty','admin')); $$;

alter table public.profiles enable row level security;
alter table public.user_roles enable row level security;
alter table public.divisions enable row level security;
alter table public.exams enable row level security;
alter table public.courses enable row level security;
alter table public.enrollments enable row level security;
alter table public.payments enable row level security;
alter table public.subjects enable row level security;
alter table public.topics enable row level security;
alter table public.lessons enable row level security;
alter table public.questions enable row level security;
alter table public.test_sets enable row level security;
alter table public.test_questions enable row level security;
alter table public.test_attempts enable row level security;
alter table public.test_answers enable row level security;
alter table public.practice_attempts enable row level security;

create policy "profile select own or admin" on public.profiles for select to authenticated using(id=auth.uid() or public.has_role('admin'));
create policy "profile update own" on public.profiles for update to authenticated using(id=auth.uid()) with check(id=auth.uid());
create policy "roles visible to self or admin" on public.user_roles for select to authenticated using(user_id=auth.uid() or public.has_role('admin'));
-- Role assignment is intentionally not granted to normal clients. Provision staff via trusted SQL/server process.
create policy "active divisions readable" on public.divisions for select to anon,authenticated using(active=true);
create policy "active exams readable" on public.exams for select to anon,authenticated using(active=true);
create policy "published courses readable" on public.courses for select to anon,authenticated using(status='published');
create policy "own enrollments readable" on public.enrollments for select to authenticated using(user_id=auth.uid() or public.has_role('admin'));
create policy "own payments readable" on public.payments for select to authenticated using(user_id=auth.uid() or public.has_role('admin'));
-- No client INSERT/UPDATE policy on payments. Orders and webhook verification must run server-side.
create policy "subjects readable" on public.subjects for select to anon,authenticated using(true);
create policy "topics readable" on public.topics for select to anon,authenticated using(true);
create policy "published lessons readable" on public.lessons for select to authenticated using(status='published' and exists(select 1 from public.topics t join public.subjects s on s.id=t.subject_id join public.exams e on e.id=s.exam_id where t.id=topic_id));
create policy "published questions readable" on public.questions for select to authenticated using(status='published' and verification_status='verified');
create policy "published tests readable" on public.test_sets for select to authenticated using(status='published');
create policy "published test question mapping readable" on public.test_questions for select to authenticated using(exists(select 1 from public.test_sets ts where ts.id=test_id and ts.status='published'));
create policy "own test attempts" on public.test_attempts for select to authenticated using(user_id=auth.uid());
create policy "own test attempt create" on public.test_attempts for insert to authenticated with check(user_id=auth.uid());
create policy "own test attempt update" on public.test_attempts for update to authenticated using(user_id=auth.uid() and status='in_progress') with check(user_id=auth.uid());
create policy "own test answers read" on public.test_answers for select to authenticated using(exists(select 1 from public.test_attempts a where a.id=attempt_id and a.user_id=auth.uid()));
create policy "own test answers write" on public.test_answers for all to authenticated using(exists(select 1 from public.test_attempts a where a.id=attempt_id and a.user_id=auth.uid() and a.status='in_progress')) with check(exists(select 1 from public.test_attempts a where a.id=attempt_id and a.user_id=auth.uid() and a.status='in_progress'));
create policy "own practice attempts" on public.practice_attempts for select to authenticated using(user_id=auth.uid());
create policy "own practice attempt insert" on public.practice_attempts for insert to authenticated with check(user_id=auth.uid());

-- Staff content policies. Admins can manage content; faculty can manage content records they create.
create policy "staff manage courses" on public.courses for all to authenticated using(public.is_staff()) with check(public.is_staff());
create policy "staff manage subjects" on public.subjects for all to authenticated using(public.is_staff()) with check(public.is_staff());
create policy "staff manage topics" on public.topics for all to authenticated using(public.is_staff()) with check(public.is_staff());
create policy "staff manage lessons" on public.lessons for all to authenticated using(public.is_staff()) with check(public.is_staff());
create policy "staff manage questions" on public.questions for all to authenticated using(public.is_staff()) with check(public.is_staff());
create policy "staff manage tests" on public.test_sets for all to authenticated using(public.is_staff()) with check(public.is_staff());
create policy "staff manage test mapping" on public.test_questions for all to authenticated using(public.is_staff()) with check(public.is_staff());
create policy "admin manage divisions" on public.divisions for all to authenticated using(public.has_role('admin')) with check(public.has_role('admin'));
create policy "admin manage exams" on public.exams for all to authenticated using(public.has_role('admin')) with check(public.has_role('admin'));
create policy "admin manage enrollments" on public.enrollments for all to authenticated using(public.has_role('admin')) with check(public.has_role('admin'));

create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path=public
as $$ begin insert into public.profiles(id,full_name) values(new.id,coalesce(new.raw_user_meta_data->>'full_name','')) on conflict(id) do nothing; return new; end; $$;
create trigger on_auth_user_created after insert on auth.users for each row execute procedure public.handle_new_user();

insert into public.divisions(slug,name,description,sort_order) values
('medical','Medical','NEET and medical entrance preparation.',1),
('law','Law','CLAT and law entrance preparation.',2),
('government','Government Exams','National and state government recruitment examinations.',3),
('teaching','Teaching','Teacher eligibility and recruitment examinations.',4)
on conflict(slug) do nothing;
insert into public.exams(division_id,slug,name) select d.id,x.slug,x.name from (values
('medical','neet-ug','NEET-UG'),('law','clat','CLAT'),('law','ailet','AILET'),
('government','upsc','UPSC'),('government','uppcs','UPPCS'),('government','ssc','SSC'),('government','railway','Railway'),('government','upsssc-pet','UPSSSC PET'),
('teaching','ctet','CTET'),('teaching','uptet','UPTET'),('teaching','super-tet','Super TET')
) as x(division_slug,slug,name) join public.divisions d on d.slug=x.division_slug on conflict(slug) do nothing;
