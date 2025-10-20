# GitHub Actions Setup Guide

This document explains how to configure GitHub Actions for CrystalShards.org.

## Overview

This repository includes the following GitHub Actions workflows:

1. **CI (Continuous Integration)** - Runs on all pull requests and pushes
   - Builds the application
   - Runs tests
   - Checks code formatting
   - Runs linter (Ameba)
   - Builds Docker images

2. **Deploy to Railway** - Deploys to Railway on push to main branch
   - Requires Railway token to be configured

3. **Dependabot** - Automatically creates PRs for dependency updates
   - Updates GitHub Actions
   - Updates Docker base images

## Required Secrets

### For Railway Deployment

To enable automatic deployment to Railway, you need to add the following secret:

1. Go to your Railway project dashboard
2. Click on your profile → "Account Settings" → "Tokens"
3. Click "Create New Token"
4. Give it a name (e.g., "GitHub Actions")
5. Copy the token

Then in GitHub:

1. Go to your repository → "Settings" → "Secrets and variables" → "Actions"
2. Click "New repository secret"
3. Name: `RAILWAY_TOKEN`
4. Value: Paste the token from Railway
5. Click "Add secret"

## Workflow Details

### CI Workflow (`.github/workflows/ci.yml`)

**Triggers:**
- Push to `main` or `master` branch
- Pull requests to `main` or `master` branch

**Jobs:**

1. **Test Job**
   - Sets up PostgreSQL and Redis services
   - Installs Crystal 1.8.1
   - Caches dependencies
   - Runs code formatting checks
   - Runs Ameba linter
   - Builds the application
   - Runs tests

2. **Build Job**
   - Builds Docker images for both `web` and `job_runner`
   - Uses Docker layer caching for faster builds
   - Validates that Dockerfiles work correctly

3. **Lint Job**
   - Checks code formatting
   - Runs static analysis

### Deploy Workflow (`.github/workflows/deploy-railway.yml`)

**Triggers:**
- Push to `main` or `master` branch
- Manual trigger via "workflow_dispatch"

**Jobs:**
- Installs Railway CLI
- Deploys to Railway using the `RAILWAY_TOKEN` secret
- Provides deployment status notifications

### Dependabot (`.github/dependabot.yml`)

**Purpose:**
Automatically creates pull requests to update dependencies.

**Updates:**
- GitHub Actions (weekly)
- Docker base images (weekly)
- Dev container images (weekly)

## Customization

### Changing Test Database

Edit `.github/workflows/ci.yml`:

```yaml
services:
  postgres:
    env:
      POSTGRES_DB: your_database_name  # Change this
```

### Adding Environment Variables to CI

Edit `.github/workflows/ci.yml` and add to the `env:` section:

```yaml
env:
  DATABASE_URL: postgres://postgres:postgres@localhost:5432/crystalshards_test
  REDIS_URL: redis://localhost:6379
  YOUR_VARIABLE: your_value
```

### Disabling Workflows

To disable a workflow temporarily:

1. Open the workflow file (e.g., `.github/workflows/deploy-railway.yml`)
2. Comment out or remove the `on:` triggers:

```yaml
# on:
#   push:
#     branches: [ main, master ]
```

Or delete the workflow file entirely.

### Branch Protection Rules

We recommend setting up branch protection rules:

1. Go to Repository → "Settings" → "Branches"
2. Click "Add rule"
3. Branch name pattern: `main` (or `master`)
4. Enable:
   - ✅ Require a pull request before merging
   - ✅ Require status checks to pass before merging
   - ✅ Require branches to be up to date before merging
   - Select status checks: `Test`, `Build`, `Lint`
   - ✅ Require conversation resolution before merging

## Monitoring Workflows

### View Workflow Runs

1. Go to the "Actions" tab in your repository
2. Select a workflow from the left sidebar
3. Click on a specific run to view details

### Debugging Failed Workflows

1. Click on the failed workflow run
2. Click on the failed job
3. Expand the failed step to view logs
4. Check the error messages

### Re-running Workflows

1. Go to the failed workflow run
2. Click "Re-run jobs" → "Re-run failed jobs" or "Re-run all jobs"

## Status Badges

Add status badges to your README.md:

```markdown
![CI](https://github.com/YOUR_USERNAME/crystalshards-orion/actions/workflows/ci.yml/badge.svg)
![Deploy](https://github.com/YOUR_USERNAME/crystalshards-orion/actions/workflows/deploy-railway.yml/badge.svg)
```

Replace `YOUR_USERNAME` with your GitHub username or organization name.

## Best Practices

1. **Always run tests locally** before pushing
2. **Keep workflows fast** by using caching
3. **Use matrix builds** for testing multiple versions
4. **Fail fast** to save CI minutes
5. **Use secrets** for sensitive data, never commit tokens
6. **Monitor workflow costs** if using private repositories

## Troubleshooting

### "RAILWAY_TOKEN not found"

**Solution:** Add the Railway token to GitHub secrets (see "Required Secrets" above)

### "Crystal version not available"

**Solution:** Update the Crystal version in `.github/workflows/ci.yml`:

```yaml
- name: Install Crystal
  uses: crystal-lang/install-crystal@v1
  with:
    crystal: 1.8.1  # Update this version
```

### "Docker build fails"

**Solution:** Test the Docker build locally first:

```bash
docker build -t test --build-arg TARGET=web -f Dockerfile .
```

### "Tests fail in CI but pass locally"

**Possible causes:**
- Environment variables not set in CI
- Database/Redis not ready
- Time zone differences
- File path differences

**Solution:** Check the CI environment configuration and ensure all required services and variables are set.

## Additional Resources

- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [Railway CLI Documentation](https://docs.railway.app/develop/cli)
- [Crystal Language CI Examples](https://crystal-lang.org/reference/guides/ci/)
