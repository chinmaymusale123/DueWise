create table if not exists public.assignments (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  subject text,
  description text,
  due_date timestamptz not null,
  priority text not null default 'medium'
    check (priority in ('low', 'medium', 'high', 'urgent')),
  status text not null default 'not-started'
    check (status in ('not-started', 'in-progress', 'completed')),
  estimated_hours numeric(6,2) not null default 1.5
    check (estimated_hours >= 0),
  created_at timestamptz not null default timezone('utc', now()),
  updated_at timestamptz not null default timezone('utc', now())
);

create index if not exists assignments_user_due_idx
  on public.assignments (user_id, due_date);

create or replace function public.set_assignments_updated_at()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  new.updated_at = timezone('utc', now());
  return new;
end;
$$;

drop trigger if exists assignments_set_updated_at on public.assignments;
create trigger assignments_set_updated_at
before update on public.assignments
for each row execute function public.set_assignments_updated_at();

alter table public.assignments enable row level security;

create policy "Users can read their own assignments"
on public.assignments for select
using ((select auth.uid()) = user_id);

create policy "Users can insert their own assignments"
on public.assignments for insert
with check ((select auth.uid()) = user_id);

create policy "Users can update their own assignments"
on public.assignments for update
using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);

create policy "Users can delete their own assignments"
on public.assignments for delete
using ((select auth.uid()) = user_id);

grant select, insert, update, delete on public.assignments to authenticated;
