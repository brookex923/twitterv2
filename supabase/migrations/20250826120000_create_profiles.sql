-- migration: create profiles table for user display info
-- purpose: store user display name, handle, and avatar for posts
-- affected tables: profiles, posts
-- special considerations: enables rls and adds granular policies for anon and authenticated roles

-- create the profiles table
create table if not exists public.profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  name text not null,
  handle text not null unique,
  avatar_url text
);

comment on table public.profiles is 'stores user display info for posts (name, handle, avatar).';
comment on column public.profiles.user_id is 'user id (matches auth.users.id)';
comment on column public.profiles.name is 'display name for the user';
comment on column public.profiles.handle is 'unique handle (username) for the user';
comment on column public.profiles.avatar_url is 'avatar image url for the user';

-- enable row level security (rls)
alter table public.profiles enable row level security;

-- rls policy: allow select for anon
create policy "anon_can_select_profiles" on public.profiles
  for select to anon
  using (true);

-- rls policy: allow select for authenticated
create policy "authenticated_can_select_profiles" on public.profiles
  for select to authenticated
  using (true);

-- rls policy: allow insert for authenticated (can only insert their own profile)
create policy "authenticated_can_insert_own_profile" on public.profiles
  for insert to authenticated
  with check (auth.uid() = user_id);

-- rls policy: allow update for authenticated (can only update their own profile)
create policy "authenticated_can_update_own_profile" on public.profiles
  for update to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- rls policy: allow delete for authenticated (can only delete their own profile)
create policy "authenticated_can_delete_own_profile" on public.profiles
  for delete to authenticated
  using (auth.uid() = user_id);

-- add a foreign key from posts.user_id to profiles.user_id for easier joins (optional, for query clarity)
do $$
begin
  if not exists (
    select 1 from information_schema.table_constraints
    where constraint_name = 'posts_user_id_fkey'
      and table_name = 'posts'
      and constraint_type = 'FOREIGN KEY'
  ) then
    alter table public.posts add constraint posts_user_id_fkey foreign key (user_id) references public.profiles(user_id) on delete cascade;
  end if;
end $$;
