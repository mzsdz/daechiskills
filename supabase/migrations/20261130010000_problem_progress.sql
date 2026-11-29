-- 학생용 앱(/app)의 "풀었음 / 오답 / 패스" 기록. 본인 것만 읽고 쓴다.
-- 기출 문제(problems)와 난이도(problem_difficulties)는 건드리지 않는다.
begin;

create table if not exists public.problem_progress (
  user_id uuid not null references auth.users(id) on delete cascade,
  problem_id uuid not null references public.problems(id) on delete cascade,
  status text not null check (status in ('done', 'wrong', 'pass')),
  updated_at timestamptz not null default now(),
  primary key (user_id, problem_id)
);

create index if not exists problem_progress_user_status on public.problem_progress (user_id, status, updated_at desc);

alter table public.problem_progress enable row level security;

create policy problem_progress_own_read on public.problem_progress
  for select to authenticated using (user_id = (select auth.uid()));
create policy problem_progress_own_insert on public.problem_progress
  for insert to authenticated with check (user_id = (select auth.uid()));
create policy problem_progress_own_update on public.problem_progress
  for update to authenticated using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
create policy problem_progress_own_delete on public.problem_progress
  for delete to authenticated using (user_id = (select auth.uid()));

grant select, insert, update, delete on public.problem_progress to authenticated;

notify pgrst, 'reload schema';
commit;
