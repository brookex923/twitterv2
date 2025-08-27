-- Seed data for posts table
-- This file populates the database with sample posts for development and testing

-- Clear existing data (optional)
-- truncate table public.posts cascade;

insert into public.posts (user_id, content, created_at, avatar_url) values
  -- sarahchen
  ('c714923a-2c3d-4886-aae3-4e6423ec35b3', 'Happy to join the community!', now() - interval '3 days', 'https://i.pravatar.cc/150?img=2'),
  -- lennyxu
  ('2764baa5-78a0-4627-abba-8ada49dd10b5', 'Excited to start posting here!', now() - interval '4 days', 'https://i.pravatar.cc/150?img=1'),
  -- brookexu2
  ('dec5e13b-d648-4c42-ba2c-8f40fd98c9bb', 'Looking forward to collaborating!', now() - interval '2 days', 'https://i.pravatar.cc/150?img=3'),
  -- jamesw
  ('ff39f399-a6f0-436f-99b8-c4f3de926c1d', 'Let''s build something great!', now() - interval '1 day', 'https://i.pravatar.cc/150?img=4'),
  -- lennyxu
  ('2764baa5-78a0-4627-abba-8ada49dd10b5', 'Here are some tips for Next.js beginners.', now() - interval '2 days', 'https://i.pravatar.cc/150?img=1'),
  -- sarahchen
  ('c714923a-2c3d-4886-aae3-4e6423ec35b3', 'What do you prefer: React or Vue?', now() - interval '1 day', 'https://i.pravatar.cc/150?img=2'),
  -- brookexu2
  ('dec5e13b-d648-4c42-ba2c-8f40fd98c9bb', 'Anyone up for a hackathon?', now() - interval '1 day', 'https://i.pravatar.cc/150?img=3'),
  -- jamesw
  ('ff39f399-a6f0-436f-99b8-c4f3de926c1d', 'Happy to review your PRs!', now() - interval '3 days', 'https://i.pravatar.cc/150?img=4'),
  -- lennyxu
  ('2764baa5-78a0-4627-abba-8ada49dd10b5', 'Ask me anything about Supabase.', now() - interval '1 day', 'https://i.pravatar.cc/150?img=1'),
  -- brookexu2
  ('dec5e13b-d648-4c42-ba2c-8f40fd98c9bb', 'Ask me anything!', now() - interval '3 days', 'https://i.pravatar.cc/150?img=3'),
  -- jamesw
  ('ff39f399-a6f0-436f-99b8-c4f3de926c1d', 'Glad to see everyone here.', now() - interval '4 days', 'https://i.pravatar.cc/150?img=4');
-- Add more posts as needed for testing
