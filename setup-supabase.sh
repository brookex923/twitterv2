#!/bin/bash

echo "🚀 Supabase Setup Script"
echo "=========================="
echo ""

echo "📋 To fix your connection issues, you need to:"
echo ""

echo "1️⃣  Get your Supabase Access Token:"
echo "   • Go to: https://supabase.com/dashboard/account/tokens"
echo "   • Click 'Generate new token'"
echo "   • Copy the token"
echo ""

echo "2️⃣  Get your Database Password:"
echo "   • Go to: https://supabase.com/dashboard/project/dosvocvewfkivqjcnwjy/settings/database"
echo "   • Look for 'Database password'"
echo "   • Copy the password"
echo ""

echo "3️⃣  Update your .env.supabase file:"
echo "   • Replace 'your_access_token_here' with your actual access token"
echo "   • Replace 'your_database_password_here' with your actual database password"
echo ""

echo "4️⃣  Then run these commands:"
echo "   export SUPABASE_ACCESS_TOKEN=your_actual_token"
echo "   export SUPABASE_DB_PASSWORD=your_actual_password"
echo "   npx supabase link --project-ref dosvocvewfkivqjcnwjy"
echo ""

echo "5️⃣  To run migrations:"
echo "   npx supabase db push"
echo ""

echo "📝 Note: The connection error you're seeing is because:"
echo "   • Missing access token for authentication"
echo "   • Missing database password for connection"
echo "   • These are required for remote database operations"
echo ""

echo "🔗 Alternative: You can also run migrations directly using:"
echo "   npx supabase db push --db-url 'postgresql://postgres.dosvocvewfkivqjcnwjy:YOUR_PASSWORD@aws-1-us-east-1.pooler.supabase.com:5432/postgres'"
echo ""
