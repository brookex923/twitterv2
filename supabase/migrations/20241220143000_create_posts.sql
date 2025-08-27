-- Migration: Create posts table
-- Purpose: Create a posts table to store social media posts with author information
-- Affected tables: posts
-- Special considerations: Includes RLS policies for secure access control

-- Create posts table
create table public.posts (
  id bigint generated always as identity primary key,
  user_id uuid references auth.users (id) on delete cascade not null,
  author_id uuid references auth.users (id) on delete cascade not null,
  content text not null,
  created_at timestamptz default now() not null,
  updated_at timestamptz default now() not null,
  is_verified boolean default false,
  -- Add constraints for data integrity
  constraint posts_content_length check (char_length(content) > 0 and char_length(content) <= 1000)
);

-- Add table comment
comment on table public.posts is 'Stores social media posts with author information, content, and metadata. user_id represents the post owner for RLS policies, while author_id represents the content creator.';

-- Add column comments
comment on column public.posts.id is 'Unique identifier for each post';
comment on column public.posts.user_id is 'Reference to the user who owns the post (for RLS policies)';
comment on column public.posts.author_id is 'Reference to the user who created the post';
comment on column public.posts.content is 'The text content of the post (max 1000 characters)';
comment on column public.posts.created_at is 'Timestamp when the post was created';
comment on column public.posts.updated_at is 'Timestamp when the post was last updated';
comment on column public.posts.is_verified is 'Whether the post author is verified';

-- Create indexes for performance
create index posts_user_id_idx on public.posts (user_id);
create index posts_author_id_idx on public.posts (author_id);
create index posts_created_at_idx on public.posts (created_at desc);
create index posts_is_verified_idx on public.posts (is_verified);

-- Enable Row Level Security (RLS)
alter table public.posts enable row level security;

-- Create RLS policies for different access scenarios

-- Policy: Allow anonymous users to read all posts (public timeline)
create policy "anon_can_read_posts" on public.posts
  for select
  to anon
  using (true);

-- Policy: Allow authenticated users to read all posts
create policy "authenticated_can_read_posts" on public.posts
  for select
  to authenticated
  using (true);

-- Policy: Allow authenticated users to create their own posts
create policy "authenticated_can_create_posts" on public.posts
  for insert
  to authenticated
  with check (auth.uid() = user_id);

-- Policy: Allow users to update only their own posts
create policy "users_can_update_own_posts" on public.posts
  for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- Policy: Allow users to delete only their own posts
create policy "users_can_delete_own_posts" on public.posts
  for delete
  to authenticated
  using (auth.uid() = author_id);

-- Create function to automatically update updated_at timestamp
create or replace function public.handle_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

-- Create trigger to automatically update updated_at column
create trigger posts_updated_at_trigger
  before update on public.posts
  for each row
  execute function public.handle_updated_at();

-- Grant necessary permissions
grant usage on schema public to anon, authenticated;
grant all on public.posts to anon, authenticated;
grant usage on sequence public.posts_id_seq to anon, authenticated;
