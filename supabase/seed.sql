-- Seed data for posts table
-- This file populates the database with sample data for development and testing

-- Clear existing data (optional - comment out if you want to keep existing data)
-- truncate table public.posts restart identity cascade;

-- Insert dummy data for posts table
insert into public.posts (user_id, avatar_url, content, is_verified) values
  -- Post 1: Sarah Chen (verified)
  ('99255e67-4ecd-4a23-a06a-4f9ced15ed8e', 'https://i.pravatar.cc/150?img=1', 'Just deployed my first Next.js app! The developer experience is incredible. Can''t wait to build more with this stack. 🚀 #NextJS #WebDev', true),
  
  -- Post 2: Alex Rodriguez
  ('99255e67-4ecd-4a23-a06a-4f9ced15ed8e', 'https://i.pravatar.cc/150?img=2', 'Working on a new social media platform. The UI/UX challenges are fascinating - balancing simplicity with functionality is harder than it looks! 💭', false),
  
  -- Post 3: Emma Thompson (verified)
  ('99255e67-4ecd-4a23-a06a-4f9ced15ed8e', 'https://i.pravatar.cc/150?img=3', 'TypeScript + Tailwind CSS is such a powerful combination. The type safety combined with rapid prototyping makes development so much more enjoyable! ✨', true),
  
  -- Post 4: Marcus Johnson
  ('99255e67-4ecd-4a23-a06a-4f9ced15ed8e', 'https://i.pravatar.cc/150?img=4', 'Just finished reading ''Atomic Habits''. The concept of 1% improvements daily is mind-blowing. Applying this to my coding practice now! 📚 #Productivity', false),
  
  -- Post 5: Zoe Williams
  ('99255e67-4ecd-4a23-a06a-4f9ced15ed8e', 'https://i.pravatar.cc/150?img=5', 'Coffee + coding = perfect Saturday morning. Working on some new React components and loving how Shadcn UI makes everything look polished! ☕️ #React #ShadcnUI', false),
  
  -- Post 6: David Kim (verified)
  ('99255e67-4ecd-4a23-a06a-4f9ced15ed8e', 'https://i.pravatar.cc/150?img=6', 'Finally got my CI/CD pipeline working! The feeling when tests pass and deployment succeeds is unmatched. DevOps is truly an art form! 🚀 #DevOps #CI_CD', true),
  
  -- Post 7: Lisa Park
  ('99255e67-4ecd-4a23-a06a-4f9ced15ed8e', 'https://i.pravatar.cc/150?img=7', 'Started learning Rust today. The ownership system is mind-bending but fascinating. Low-level programming is a whole different world! 🦀 #Rust #Programming', false),
  
  -- Post 8: James Wilson
  ('99255e67-4ecd-4a23-a06a-4f9ced15ed8e', 'https://i.pravatar.cc/150?img=8', 'Just completed a 48-hour hackathon! Sleep-deprived but proud of what we built. The energy and creativity in these events is incredible! 💻 #Hackathon #Innovation', false),
  
  -- Post 9: Maria Garcia (verified)
  ('99255e67-4ecd-4a23-a06a-4f9ced15ed8e', 'https://i.pravatar.cc/150?img=9', 'GraphQL vs REST API debate is heating up in our team. Both have their merits, but I''m leaning towards GraphQL for its flexibility! 🔍 #GraphQL #API #WebDev', true),
  
  -- Post 10: Tom Anderson
  ('99255e67-4ecd-4a23-a06a-4f9ced15ed8e', 'https://i.pravatar.cc/150?img=10', 'Microservices architecture is like playing with LEGO blocks - small, focused, and when done right, incredibly powerful! 🧱 #Microservices #Architecture', false);

-- Display the inserted data
select 
  id,
  user_id,
  avatar_url,
  content,
  is_verified,
  created_at
from public.posts
order by created_at desc;
