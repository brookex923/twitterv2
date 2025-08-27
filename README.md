# Cursor x Supabase

A Next.js application with Supabase authentication featuring email + password sign-up and sign-in functionality.

## Features

- ✅ Email + Password Authentication
- ✅ User Registration with Username
- ✅ User Sign In
- ✅ Protected Routes
- ✅ User Metadata Storage
- ✅ Responsive Design with Tailwind CSS
- ✅ TypeScript Support

## Prerequisites

- Node.js 18+ 
- npm or yarn
- Supabase account and project

## Setup

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd cursorxsupabase
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Set up Supabase**
   - Go to [supabase.com](https://supabase.com) and create a new project
   - Get your project URL and anon key from the project settings
   - Copy `.env.local.example` to `.env.local` and fill in your Supabase credentials:
   ```bash
   cp .env.local.example .env.local
   ```

4. **Configure environment variables**
   Edit `.env.local` and add your Supabase credentials:
   ```env
   NEXT_PUBLIC_SUPABASE_URL=your_supabase_project_url
   NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key
   ```

5. **Run the development server**
   ```bash
   npm run dev
   ```

6. **Open your browser**
   Navigate to [http://localhost:3000](http://localhost:3000)

## Authentication Flow

1. **Sign Up**: Users can create an account with email, password, and username
2. **Email Confirmation**: Users must confirm their email before they can sign in (when enabled in Supabase)
3. **Sign In**: Existing users can sign in with email and password after email confirmation
4. **User Metadata**: Username is stored in Supabase user metadata
5. **Protected Routes**: Authenticated users can access the main application
6. **Sign Out**: Users can sign out and return to the auth page

## Project Structure

```
src/
├── app/
│   ├── auth/           # Authentication pages
│   │   ├── page.tsx    # Sign up/sign in form
│   │   ├── confirm/    # Email confirmation page
│   │   └── verify/     # Email verification callback
│   ├── layout.tsx      # Root layout with AuthProvider
│   └── page.tsx        # Home page with posts
├── components/
│   └── protected-route.tsx  # Route protection component
├── contexts/
│   └── auth-context.tsx     # Authentication context
└── lib/
    └── supabase.ts          # Supabase client configuration
```

## Technologies Used

- **Next.js 15** - React framework with App Router
- **TypeScript** - Type safety
- **Supabase** - Backend as a Service with authentication
- **Tailwind CSS** - Utility-first CSS framework
- **React Context** - State management

## Environment Variables

| Variable | Description |
|----------|-------------|
| `NEXT_PUBLIC_SUPABASE_URL` | Your Supabase project URL |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | Your Supabase anonymous key |

## Available Scripts

- `npm run dev` - Start development server
- `npm run build` - Build for production
- `npm run start` - Start production server
- `npm run lint` - Run ESLint

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## License

This project is open source and available under the [MIT License](LICENSE).
