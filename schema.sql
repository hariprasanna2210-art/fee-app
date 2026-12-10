-- Run this entire script in Supabase Dashboard -> SQL Editor.
create extension if not exists pgcrypto;

create table if not exists public.students (
  id uuid primary key default gen_random_uuid(),
  serial_no text unique,
  student_name text not null,
  course_name text not null,
  joining_date date,
  course_fee numeric(12,2) not null default 0 check (course_fee >= 0),
  class_status text not null default 'Ongoing' check (class_status in ('Ongoing','Completed','Discontinued')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.payments (
  id uuid primary key default gen_random_uuid(),
  student_id uuid not null references public.students(id) on delete cascade,
  amount numeric(12,2) not null check (amount > 0),
  payment_date date not null default current_date,
  payment_method text not null default 'Cash',
  reference text,
  notes text,
  created_at timestamptz not null default now()
);

create index if not exists payments_student_id_idx on public.payments(student_id);
create index if not exists payments_payment_date_idx on public.payments(payment_date);

alter table public.students enable row level security;
alter table public.payments enable row level security;

-- This starter app is designed for one admin account. Disable public sign-ups
-- in Authentication -> Settings after creating your admin user.
drop policy if exists "Admin can manage students" on public.students;
create policy "Admin can manage students" on public.students
  for all to authenticated using (true) with check (true);

drop policy if exists "Admin can manage payments" on public.payments;
create policy "Admin can manage payments" on public.payments
  for all to authenticated using (true) with check (true);
