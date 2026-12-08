-- ────────────────────────────────────────────────────────────────
--  Winter Daydream · 동기모임용 (donggi-winter-cabin)
--  Supabase 대시보드 → SQL Editor 에 그대로 붙여 실행하세요.
--  · 이 사이트가 쓰는 동기모임 전용 테이블 두 개를 만듭니다.
--  · 여러 번 실행해도 안전합니다 (if not exists / drop policy if exists).
-- ────────────────────────────────────────────────────────────────

-- 1) 트리 오너먼트(메모) -------------------------------------------
create table if not exists public.donggi_tree_ornaments (
  id          bigint      generated always as identity primary key,
  nickname    text        not null default '',
  message     text        not null default '',
  shape       text        not null default 'ball',
  color       text        not null default 'red',
  pattern     text        not null default 'plain',
  slot_index  integer     not null default 0,
  pin         text,                                    -- 삭제용 비밀번호 (4자 이상)
  created_at  timestamptz not null default now()
);

create index if not exists donggi_tree_ornaments_created_at_idx
  on public.donggi_tree_ornaments (created_at asc);

alter table public.donggi_tree_ornaments enable row level security;

drop policy if exists "donggi ornaments read"   on public.donggi_tree_ornaments;
drop policy if exists "donggi ornaments write"  on public.donggi_tree_ornaments;
drop policy if exists "donggi ornaments delete" on public.donggi_tree_ornaments;

create policy "donggi ornaments read"
  on public.donggi_tree_ornaments for select to anon, authenticated using (true);

create policy "donggi ornaments write"
  on public.donggi_tree_ornaments for insert to anon, authenticated with check (true);

create policy "donggi ornaments delete"
  on public.donggi_tree_ornaments for delete to anon, authenticated using (true);

grant select, insert, delete on public.donggi_tree_ornaments to anon, authenticated;

-- 2) 눈사람 · 눈오리 (6시간 동안 서버에 남김, 조회는 created_at >= 6시간 전) ---
create table if not exists public.donggi_snow_creations (
  id          text        primary key,                  -- 클라이언트가 발급 (s…/d…)
  kind        text        not null,                     -- 'snowman' | 'duck'
  x           double precision not null,
  z           double precision not null,
  rot         double precision not null default 0,
  scarf       integer     not null default 0,
  nickname    text        not null default '',
  species     text        not null default 'deer',      -- deer | cat | dog | mouse
  owner_id    text        not null default '',
  created_at  timestamptz not null default now()
);

create index if not exists donggi_snow_creations_created_at_idx
  on public.donggi_snow_creations (created_at desc);

alter table public.donggi_snow_creations enable row level security;

drop policy if exists "donggi snow read"   on public.donggi_snow_creations;
drop policy if exists "donggi snow write"  on public.donggi_snow_creations;
drop policy if exists "donggi snow delete" on public.donggi_snow_creations;

create policy "donggi snow read"
  on public.donggi_snow_creations for select to anon, authenticated using (true);

create policy "donggi snow write"
  on public.donggi_snow_creations for insert to anon, authenticated
  with check (kind in ('snowman', 'duck'));

create policy "donggi snow delete"
  on public.donggi_snow_creations for delete to anon, authenticated using (true);

grant select, insert, delete on public.donggi_snow_creations to anon, authenticated;
