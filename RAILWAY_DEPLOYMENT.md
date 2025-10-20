# Railway Deployment Guide

This guide will help you deploy CrystalShards.org to Railway.

## Prerequisites

- Railway account (https://railway.app)
- Railway CLI installed (optional, but recommended)
- GitHub token for indexing repositories

## Services Required

This application requires the following services:

1. **PostgreSQL Database** - Primary data store
2. **Redis** - Caching and job queue
3. **Web Service** - Main web application
4. **Job Runner** - Background job processor

## Deployment Steps

### Option 1: Deploy via Railway Dashboard

1. **Create a new project on Railway**
   - Go to https://railway.app
   - Click "New Project"
   - Select "Deploy from GitHub repo"
   - Select this repository

2. **Add PostgreSQL Database**
   - Click "New Service"
   - Select "Database"
   - Choose "PostgreSQL"
   - Railway will automatically set DATABASE_URL

3. **Add Redis**
   - Click "New Service"
   - Select "Database"
   - Choose "Redis"
   - Railway will automatically set REDIS_URL

4. **Configure Web Service**
   - Select the main service (auto-created from repo)
   - Go to "Settings" → "Deploy"
   - Set Dockerfile path: `Dockerfile`
   - Go to "Variables" and add:
     - `PORT` = 3000
     - `GITHUB_TOKEN` = your GitHub personal access token
     - `DATABASE_URL` = (reference from PostgreSQL service)
     - `REDIS_URL` = (reference from Redis service)

5. **Add Job Runner Service**
   - Click "New Service"
   - Select "GitHub Repo"
   - Choose the same repository
   - Go to "Settings" → "Deploy"
   - Set Dockerfile path: `Dockerfile.job_runner`
   - Go to "Variables" and add the same environment variables as web service

6. **Run Database Migrations**
   - After first deployment, run migrations:
   - In Railway dashboard, go to web service
   - Open "Deploy Logs"
   - Or use Railway CLI: `railway run bin/migrate`

### Option 2: Deploy via Railway CLI

```bash
# Install Railway CLI
npm i -g @railway/cli

# Login to Railway
railway login

# Create new project
railway init

# Add PostgreSQL
railway add --database postgresql

# Add Redis
railway add --database redis

# Set environment variables
railway variables set GITHUB_TOKEN=your_github_token_here
railway variables set PORT=3000

# Deploy
railway up

# Run migrations (after first deploy)
railway run bin/migrate
```

## Environment Variables

| Variable | Description | Required |
|----------|-------------|----------|
| DATABASE_URL | PostgreSQL connection string | Yes (auto-set by Railway) |
| REDIS_URL | Redis connection string | Yes (auto-set by Railway) |
| GITHUB_TOKEN | GitHub personal access token for API | Yes |
| PORT | Port for web service to listen on | Yes (default: 3000) |

## Post-Deployment

1. **Run migrations**: Ensure database schema is created
2. **Start indexing**: The job runner will automatically start indexing GitHub repositories
3. **Monitor logs**: Check Railway dashboard for any errors

## Troubleshooting

- **Build fails**: Check that Crystal 1.8.1 is compatible with all dependencies
- **Database connection issues**: Verify DATABASE_URL is set correctly
- **Redis connection issues**: Verify REDIS_URL is set correctly
- **No data appearing**: Check job_runner logs to ensure indexing is working

## Custom Domain (Optional)

1. Go to web service settings
2. Click "Domains"
3. Add your custom domain
4. Update DNS records as instructed by Railway
