"use client";

import Link from "next/link";

interface Post {
  id: string;
  author: {
    name: string;
    handle: string;
    avatar: string;
  };
  content: string;
  timestamp: string;
  isVerified?: boolean;
}

const dummyPosts: Post[] = [
  {
    id: "1",
    author: {
      name: "Sarah Chen",
      handle: "sarahchen",
      avatar: "https://i.pravatar.cc/150?img=1"
    },
    content: "Just deployed my first Next.js app! The developer experience is incredible. Can't wait to build more with this stack. 🚀 #NextJS #WebDev",
    timestamp: "2h ago",
    isVerified: true
  },
  {
    id: "2",
    author: {
      name: "Alex Rodriguez",
      handle: "alexdev",
      avatar: "https://i.pravatar.cc/150?img=2"
    },
    content: "Working on a new social media platform. The UI/UX challenges are fascinating - balancing simplicity with functionality is harder than it looks! 💭",
    timestamp: "4h ago"
  },
  {
    id: "3",
    author: {
      name: "Emma Thompson",
      handle: "emma_tech",
      avatar: "https://i.pravatar.cc/150?img=3"
    },
    content: "TypeScript + Tailwind CSS is such a powerful combination. The type safety combined with rapid prototyping makes development so much more enjoyable! ✨",
    timestamp: "6h ago",
    isVerified: true
  },
  {
    id: "4",
    author: {
      name: "Marcus Johnson",
      handle: "marcusj",
      avatar: "https://i.pravatar.cc/150?img=4"
    },
    content: "Just finished reading 'Atomic Habits'. The concept of 1% improvements daily is mind-blowing. Applying this to my coding practice now! 📚 #Productivity",
    timestamp: "8h ago"
  },
  {
    id: "5",
    author: {
      name: "Zoe Williams",
      handle: "zoewill",
      avatar: "https://i.pravatar.cc/150?img=5"
    },
    content: "Coffee + coding = perfect Saturday morning. Working on some new React components and loving how Shadcn UI makes everything look polished! ☕️ #React #ShadcnUI",
    timestamp: "1d ago"
  },
  {
    id: "6",
    author: {
      name: "David Kim",
      handle: "davidkim",
      avatar: "https://i.pravatar.cc/150?img=6"
    },
    content: "Finally got my CI/CD pipeline working! The feeling when tests pass and deployment succeeds is unmatched. DevOps is truly an art form! 🚀 #DevOps #CI_CD",
    timestamp: "1d ago",
    isVerified: true
  },
  {
    id: "7",
    author: {
      name: "Lisa Park",
      handle: "lisapark",
      avatar: "https://i.pravatar.cc/150?img=7"
    },
    content: "Started learning Rust today. The ownership system is mind-bending but fascinating. Low-level programming is a whole different world! 🦀 #Rust #Programming",
    timestamp: "2d ago"
  },
  {
    id: "8",
    author: {
      name: "James Wilson",
      handle: "jamesw",
      avatar: "https://i.pravatar.cc/150?img=8"
    },
    content: "Just completed a 48-hour hackathon! Sleep-deprived but proud of what we built. The energy and creativity in these events is incredible! 💻 #Hackathon #Innovation",
    timestamp: "2d ago"
  },
  {
    id: "9",
    author: {
      name: "Maria Garcia",
      handle: "mariag",
      avatar: "https://i.pravatar.cc/150?img=9"
    },
    content: "GraphQL vs REST API debate is heating up in our team. Both have their merits, but I'm leaning towards GraphQL for its flexibility! 🔍 #GraphQL #API #WebDev",
    timestamp: "3d ago",
    isVerified: true
  },
  {
    id: "10",
    author: {
      name: "Tom Anderson",
      handle: "tomanderson",
      avatar: "https://i.pravatar.cc/150?img=10"
    },
    content: "Microservices architecture is like playing with LEGO blocks - small, focused, and when done right, incredibly powerful! 🧱 #Microservices #Architecture",
    timestamp: "3d ago"
  },
  {
    id: "11",
    author: {
      name: "Nina Patel",
      handle: "ninapatel",
      avatar: "https://i.pravatar.cc/150?img=11"
    },
    content: "Just discovered the power of CSS Grid! Layouts that used to take hours now take minutes. CSS has evolved so much! 🎨 #CSS #Grid #WebDesign",
    timestamp: "4d ago"
  },
  {
    id: "12",
    author: {
      name: "Carlos Mendez",
      handle: "carlosm",
      avatar: "https://i.pravatar.cc/150?img=12"
    },
    content: "Docker containers are like shipping containers for code - standardized, portable, and they just work everywhere! 🐳 #Docker #DevOps #Containers",
    timestamp: "4d ago"
  },
  {
    id: "13",
    author: {
      name: "Rachel Green",
      handle: "rachelg",
      avatar: "https://i.pravatar.cc/150?img=13"
    },
    content: "Pair programming session today was amazing! Two minds are definitely better than one. The code quality and knowledge sharing is incredible! 👥 #PairProgramming #Collaboration",
    timestamp: "5d ago",
    isVerified: true
  },
  {
    id: "14",
    author: {
      name: "Kevin Zhang",
      handle: "kevinz",
      avatar: "https://i.pravatar.cc/150?img=14"
    },
    content: "Just implemented dark mode in our app! The user feedback has been overwhelmingly positive. Dark themes are here to stay! 🌙 #DarkMode #UX #Accessibility",
    timestamp: "5d ago"
  },
  {
    id: "15",
    author: {
      name: "Amanda Foster",
      handle: "amandaf",
      avatar: "https://i.pravatar.cc/150?img=15"
    },
    content: "Test-driven development has completely changed how I write code. Writing tests first forces you to think about the design upfront! 🧪 #TDD #Testing #BestPractices",
    timestamp: "6d ago"
  }
];

function PostCard({ post }: { post: Post }) {
  return (
    <article className="border-b border-gray-200 dark:border-gray-800 p-4 hover:bg-gray-50 dark:hover:bg-gray-900/50 transition-colors">
      <div className="flex space-x-3">
        <div className="flex-shrink-0">
          <img
            src={post.author.avatar}
            alt={`${post.author.name}'s avatar`}
            width={48}
            height={48}
            className="rounded-full object-cover"
          />
        </div>
        
        <div className="flex-1 min-w-0">
          <div className="flex items-center space-x-2 mb-1">
            <h3 className="font-semibold text-gray-900 dark:text-white text-sm">
              {post.author.name}
            </h3>
            {post.isVerified && (
              <svg className="w-4 h-4 text-blue-500" fill="currentColor" viewBox="0 0 20 20">
                <path fillRule="evenodd" d="M6.267 3.455a3.066 3.066 0 001.745-.723 3.066 3.066 0 013.976 0 3.066 3.066 0 001.745.723 3.066 3.066 0 012.812 2.812c.051.643.304 1.254.723 1.745a3.066 3.066 0 010 3.976 3.066 3.066 0 00-.723 1.745 3.066 3.066 0 01-2.812 2.812 3.066 3.066 0 00-1.745.723 3.066 3.066 0 01-3.976 0 3.066 3.066 0 00-1.745-.723 3.066 3.066 0 01-2.812-2.812 3.066 3.066 0 00-.723-1.745 3.066 3.066 0 010-3.976 3.066 3.066 0 00.723-1.745 3.066 3.066 0 012.812-2.812zm7.44 5.252a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clipRule="evenodd" />
              </svg>
            )}
            <span className="text-gray-500 dark:text-gray-400 text-sm">
              @{post.author.handle}
            </span>
            <span className="text-gray-500 dark:text-gray-400 text-sm">·</span>
            <span className="text-gray-500 dark:text-gray-400 text-sm">
              {post.timestamp}
            </span>
          </div>
          
          <p className="text-gray-900 dark:text-white text-sm leading-relaxed mb-3">
            {post.content}
          </p>
          
          <div className="flex items-center justify-between text-gray-500 dark:text-gray-400">
            <div className="flex items-center space-x-8">
              <button className="flex items-center space-x-2 hover:text-blue-500 transition-colors">
                <svg className="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z" />
                </svg>
                <span className="text-sm">Reply</span>
              </button>
              
              <button className="flex items-center space-x-2 hover:text-green-500 transition-colors">
                <svg className="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15" />
                </svg>
                <span className="text-sm">Repost</span>
              </button>
              
              <button className="flex items-center space-x-2 hover:text-red-500 transition-colors">
                <svg className="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z" />
                </svg>
                <span className="text-sm">Like</span>
              </button>
              
              <button className="flex items-center space-x-2 hover:text-blue-500 transition-colors">
                <svg className="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M8.684 13.342C8.886 12.938 9 12.482 9 12c0-.482-.114-.938-.316-1.342m0 2.684a3 3 0 110-2.684m0 2.684l6.632 3.316m-6.632-6l6.632-3.316m0 0a3 3 0 105.367-2.684 3 3 0 00-5.367 2.684zm0 9.316a3 3 0 105.367 2.684 3 3 0 00-5.367-2.684z" />
                </svg>
                <span className="text-sm">Share</span>
              </button>
            </div>
          </div>
        </div>
      </div>
    </article>
  );
}

export default function Home() {
  // Mock authentication state - in a real app this would come from your auth system
  const isAuthenticated = false; // Change this to false to see the sign-in button
  const username = "JohnDoe";

  return (
    <div className="min-h-screen bg-white dark:bg-gray-950">
      {/* Header */}
      <header className="sticky top-0 z-10 bg-white/80 dark:bg-gray-950/80 backdrop-blur-md border-b border-gray-200 dark:border-gray-800">
        <div className="max-w-2xl mx-auto px-4 py-3">
          <div className="flex items-center justify-between">
            <h1 className="text-xl font-bold text-gray-900 dark:text-white">
              Home
            </h1>
            <div className="flex items-center space-x-3">
              <button className="p-2 rounded-full hover:bg-gray-100 dark:hover:bg-gray-800 transition-colors">
                <svg className="w-5 h-5 text-gray-600 dark:text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M12 5v.01M12 12v.01M12 19v.01M12 6a1 1 0 110-2 1 1 0 010 2zm0 7a1 1 0 110-2 1 1 0 010 2zm0 7a1 1 0 110-2 1 1 0 010 2z" />
                </svg>
              </button>
              {isAuthenticated ? (
                <span className="text-gray-900 dark:text-white font-medium">
                  Hello, {username}!
                </span>
              ) : (
                <Link 
                  href="/auth"
                  className="bg-blue-500 hover:bg-blue-600 text-white font-semibold px-4 py-2 rounded-full transition-colors"
                >
                  Sign In
                </Link>
              )}
            </div>
          </div>
        </div>
      </header>

      {/* Main Content */}
      <main className="max-w-2xl mx-auto">
        {/* Create Post Section */}
        <div className="border-b border-gray-200 dark:border-gray-800 p-4">
          <div className="flex space-x-3">
            <img
              src="https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face"
              alt="Your avatar"
              width={48}
              height={48}
              className="rounded-full object-cover"
            />
            <div className="flex-1">
              <textarea
                placeholder="What's happening?"
                className="w-full resize-none border-none outline-none bg-transparent text-gray-900 dark:text-white placeholder-gray-500 dark:placeholder-gray-400 text-lg"
                rows={3}
              />
              <div className="flex items-center justify-between pt-3">
                <div className="flex items-center space-x-4 text-blue-500">
                  <button className="p-2 rounded-full hover:bg-blue-50 dark:hover:bg-blue-900/20 transition-colors">
                    <svg className="w-5 h-5" fill="currentColor" viewBox="0 0 20 20">
                      <path fillRule="evenodd" d="M4 3a2 2 0 00-2 2v10a2 2 0 002 2h12a2 2 0 002-2V5a2 2 0 00-2-2H4zm12 12H4l4-8 3 6 2-4 3 6z" clipRule="evenodd" />
                    </svg>
                  </button>
                  <button className="p-2 rounded-full hover:bg-blue-50 dark:hover:bg-blue-900/20 transition-colors">
                    <svg className="w-5 h-5" fill="currentColor" viewBox="0 0 20 20">
                      <path fillRule="evenodd" d="M3 4a1 1 0 011-1h12a1 1 0 110 2H4a1 1 0 01-1-1zm0 4a1 1 0 011-1h12a1 1 0 110 2H4a1 1 0 01-1-1zm0 4a1 1 0 011-1h12a1 1 0 110 2H4a1 1 0 01-1-1z" clipRule="evenodd" />
                    </svg>
                  </button>
                  <button className="p-2 rounded-full hover:bg-blue-50 dark:hover:bg-blue-900/20 transition-colors">
                    <svg className="w-5 h-5" fill="currentColor" viewBox="0 0 20 20">
                      <path fillRule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM7 9a1 1 0 100-2 1 1 0 000 2zm7-1a1 1 0 11-2 0 1 1 0 012 0zm-7.536 5.879a1 1 0 001.415 0 3 3 0 014.242 0 1 1 0 001.415-1.415 5 5 0 00-7.072 0 1 1 0 000 1.415zM9 11a1 1 0 100-2 1 1 0 000 2z" clipRule="evenodd" />
                    </svg>
                  </button>
                </div>
                <button className="bg-blue-500 hover:bg-blue-600 text-white font-semibold px-6 py-2 rounded-full transition-colors disabled:opacity-50 disabled:cursor-not-allowed">
                  Post
                </button>
              </div>
            </div>
          </div>
        </div>

        {/* Posts List */}
        <div className="divide-y divide-gray-200 dark:divide-gray-800">
          {dummyPosts.map((post) => (
            <PostCard key={post.id} post={post} />
          ))}
        </div>
      </main>
    </div>
  );
}
