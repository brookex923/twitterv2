-- Seed data for profiles table
-- This file populates the database with sample user profiles for development and testing

-- Clear existing data (optional - comment out if you want to keep existing data)
-- truncate table public.profiles cascade;

-- Insert dummy data for profiles table
insert into public.profiles (user_id, name, handle, avatar_url) values
  -- lennyxu
  ('2764baa5-78a0-4627-abba-8ada49dd10b5', 'lennyxu', 'lennyxu', 'https://i.pravatar.cc/150?img=1'),
  -- sarahchen
  ('c714923a-2c3d-4886-aae3-4e6423ec35b3', 'sarahchen', 'sarahchen', 'https://i.pravatar.cc/150?img=2'),
  -- brookexu2
  ('dec5e13b-d648-4c42-ba2c-8f40fd98c9bb', 'brookexu2', 'brookexu2', 'https://i.pravatar.cc/150?img=3'),
  -- jamesw
  ('ff39f399-a6f0-436f-99b8-c4f3de926c1d', 'jamesw', 'jamesw', 'https://i.pravatar.cc/150?img=4');

-- Display the inserted data
-- select 
--   user_id,
--   name,
--   handle,
--   avatar_url
-- from public.profiles
-- order by name;
