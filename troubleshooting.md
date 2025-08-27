# Supabase Connection Troubleshooting Guide

## Current Issue
Connection to Supabase database is being refused with error:
```
failed to connect to postgres: failed to connect to `host=aws-1-us-east-1.pooler.supabase.com user=postgres.dosvocvewfkivqjcnwjy database=postgres`: dial error (dial tcp 3.227.209.82:5432: connect: connection refused)
```

## Possible Causes & Solutions

### 1. Database is Paused (Most Likely)
**Cause**: Supabase free tier databases are automatically paused after 7 days of inactivity
**Solution**: 
- Go to [Supabase Dashboard](https://supabase.com/dashboard/project/dosvocvewfkivqjcnwjy)
- Look for a "Resume" button on your project
- Click "Resume" to wake up the database
- Wait a few minutes for the database to fully start

### 2. Network Restrictions
**Cause**: Your IP address might be blocked
**Solution**:
- Go to [Project Settings > Database](https://supabase.com/dashboard/project/dosvocvewfkivqjcnwjy/settings/database)
- Check "Network restrictions" section
- Ensure your IP is allowed or temporarily disable restrictions

### 3. Database Password Issues
**Current Password**: `JnM5NFEtuOzSuD76`
**Solution**:
- Go to [Project Settings > Database](https://supabase.com/dashboard/project/dosvocvewfkivqjcnwjy/settings/database)
- Reset the database password
- Update your `.env.local` file with the new password

### 4. Connection Pooler Issues
**Cause**: The connection pooler might be disabled or misconfigured
**Solution**:
- Check if connection pooler is enabled in project settings
- Try connecting directly to the database instead of the pooler

## Immediate Steps to Try

### Step 1: Resume Database (if paused)
1. Go to [Supabase Dashboard](https://supabase.com/dashboard/project/dosvocvewfkivqjcnwjy)
2. Look for "Resume" button
3. Click it and wait 2-3 minutes

### Step 2: Test Connection
After resuming, try:
```bash
npx supabase link --project-ref dosvocvewfkivqjcnwjy
```

### Step 3: Run Migration
If connection works:
```bash
npx supabase db push
```

## Alternative: Manual Migration

If CLI connection continues to fail, you can:

1. **Use Supabase Dashboard SQL Editor**:
   - Go to [SQL Editor](https://supabase.com/dashboard/project/dosvocvewfkivqjcnwjy/sql)
   - Copy the SQL from `supabase/migrations/20241220143000_create_posts.sql`
   - Paste and run it in the SQL editor

2. **Use a Database Client**:
   - Connect using pgAdmin, DBeaver, or similar
   - Use connection details from your project settings
   - Run the migration SQL manually

## Connection Details
- **Project Ref**: `dosvocvewfkivqjcnwjy`
- **Database Password**: `JnM5NFEtuOzSuD76`
- **Host**: `aws-1-us-east-1.pooler.supabase.com`
- **Port**: `6543` (pooler) or `5432` (direct)
- **Database**: `postgres`
- **User**: `postgres.dosvocvewfkivqjcnwjy`

## Next Steps
1. Check if database is paused and resume if needed
2. Verify network restrictions
3. Test connection again
4. If still failing, use manual migration through dashboard
