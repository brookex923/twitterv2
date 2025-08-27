-- Migration: Replace author_id with avatar_url in posts table
-- Purpose: Since author_id is the same as user_id, replace it with avatar_url for better data structure
-- Affected tables: posts
-- Special considerations: This migration drops and recreates columns, ensure data backup if needed

-- First, drop existing RLS policies that reference author_id
drop policy if exists "authenticated_can_create_posts" on public.posts;
drop policy if exists "users_can_update_own_posts" on public.posts;
drop policy if exists "users_can_delete_own_posts" on public.posts;

-- Add the new avatar_url column
alter table public.posts add column avatar_url text;

-- Add comment for the new column
comment on column public.posts.avatar_url is 'URL to the avatar image of the post author';

-- Update existing rows to set a default avatar (you can customize this)
update public.posts set avatar_url = 'https://i.pravatar.cc/150?img=1' where avatar_url is null;

-- Make the column not null after setting default values
alter table public.posts alter column avatar_url set not null;

-- Drop the old author_id column and its foreign key constraint
alter table public.posts drop constraint if exists posts_author_id_fkey;
alter table public.posts drop column author_id;

-- Drop the old index on author_id
drop index if exists posts_author_id_idx;

-- Recreate RLS policies using user_id instead of author_id
create policy "authenticated_can_create_posts" on public.posts
  for insert
  to authenticated
  with check (auth.uid() = user_id);

create policy "users_can_update_own_posts" on public.posts
  for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create policy "users_can_delete_own_posts" on public.posts
  for delete
  to authenticated
  using (auth.uid() = user_id);

-- Update the table comment to reflect the new structure
comment on table public.posts is 'Stores social media posts with user ownership, content, and metadata. user_id represents the post owner for RLS policies, while avatar_url stores the author avatar image.';

-- Update column comments to reflect the new structure
comment on column public.posts.user_id is 'Reference to the user who owns the post (for RLS policies and content creation)';
comment on column public.posts.avatar_url is 'URL to the avatar image of the post author';

-- Add constraint to ensure avatar_url is a valid URL format (basic validation)
alter table public.posts add constraint posts_avatar_url_format check (avatar_url ~ '^https?://.+');

-- Add constraint to ensure avatar_url is not empty
alter table public.posts add constraint posts_avatar_url_not_empty check (char_length(avatar_url) > 0);
