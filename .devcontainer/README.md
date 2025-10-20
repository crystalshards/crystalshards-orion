# Dev Container for CrystalShards.org

This directory contains the configuration for developing CrystalShards.org in a containerized environment using VS Code Dev Containers.

## What's Included

### Services

- **Crystal 1.8.1** development environment (Alpine-based)
- **PostgreSQL 15** database server
- **Redis 7** cache and job queue
- Pre-configured Crystal language tools and extensions

### VS Code Extensions

- Crystal Language Tools (syntax highlighting, language server)
- Docker tools
- GitLens
- GitHub Copilot (if available)
- Prettier, ESLint, and YAML support
- Spell checker

## Prerequisites

1. **Docker Desktop** installed and running
   - Windows/Mac: [Docker Desktop](https://www.docker.com/products/docker-desktop)
   - Linux: [Docker Engine](https://docs.docker.com/engine/install/)

2. **VS Code** with the **Dev Containers** extension
   - Install from: https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers

3. **GitHub Token** (optional, for repository indexing)
   - Create a personal access token at: https://github.com/settings/tokens
   - Set it in your environment: `export GITHUB_TOKEN=your_token_here`

## Getting Started

### Option 1: Using VS Code Command Palette

1. Open this project in VS Code
2. Press `F1` or `Cmd+Shift+P` (Mac) / `Ctrl+Shift+P` (Windows/Linux)
3. Type and select: **"Dev Containers: Reopen in Container"**
4. Wait for the container to build and start (first time may take 5-10 minutes)
5. The post-create script will automatically:
   - Install Crystal dependencies
   - Set up the database
   - Run migrations
   - Build the application

### Option 2: Using Dev Containers Extension

1. Click the green button in the bottom-left corner of VS Code
2. Select **"Reopen in Container"**
3. Wait for setup to complete

## What Happens During Setup

The `post-create.sh` script automatically:

1. ✅ Installs all Crystal dependencies (`shards install`)
2. ✅ Waits for PostgreSQL and Redis to be ready
3. ✅ Builds the database migration tool
4. ✅ Runs database migrations
5. ✅ Builds the web and job_runner applications

## Running the Application

### Web Server

```bash
# Using the built binary
./bin/web

# Using sentry for auto-reload during development
./dev/sentry
```

The web server will be available at http://localhost:3000

### Job Runner (Background Jobs)

```bash
# Using the built binary
./bin/job_runner

# Using sentry for auto-reload during development
./dev/sentry -c .sentry.job_runner.yml
```

### Running Migrations

```bash
./bin/migrate
```

## Development Workflow

### Installing New Dependencies

```bash
# Edit shard.yml, then:
shards install
shards build
```

### Running Tests

```bash
crystal spec
```

### Database Management

#### Connect to PostgreSQL

```bash
# From inside the container
psql -h postgres -U postgres -d crystalshards

# Or using connection string
psql $DATABASE_URL
```

#### Connect to Redis

```bash
# From inside the container
redis-cli -h redis
```

#### Reset Database

```bash
# Drop and recreate
psql -h postgres -U postgres -c "DROP DATABASE crystalshards;"
psql -h postgres -U postgres -c "CREATE DATABASE crystalshards;"
./bin/migrate
```

## Customization

### Environment Variables

Edit `.devcontainer/docker-compose.yml` to add or modify environment variables:

```yaml
environment:
  - DATABASE_URL=postgres://postgres:postgres@postgres:5432/crystalshards
  - REDIS_URL=redis://redis:6379
  - GITHUB_TOKEN=${GITHUB_TOKEN}
  - PORT=3000
  - CRYSTAL_LOG_LEVEL=DEBUG
```

### VS Code Settings

Edit `.devcontainer/devcontainer.json` to customize VS Code settings and extensions.

### Installing Additional Tools

Edit `.devcontainer/Dockerfile` to add more system packages:

```dockerfile
RUN apk add --no-cache \
    your-package-here
```

## Ports

The following ports are forwarded to your host machine:

- **3000**: Web application
- **5432**: PostgreSQL database
- **6379**: Redis cache

## Troubleshooting

### Container won't start

1. Make sure Docker Desktop is running
2. Try rebuilding: `Dev Containers: Rebuild Container`
3. Check Docker logs in the VS Code terminal

### Database connection issues

```bash
# Check if PostgreSQL is running
pg_isready -h postgres -U postgres

# View PostgreSQL logs
docker logs <postgres-container-id>
```

### Redis connection issues

```bash
# Check if Redis is running
redis-cli -h redis ping

# Should return "PONG"
```

### Dependencies not installing

```bash
# Manually install dependencies
shards install --ignore-crystal-version

# Or force update
shards update
```

### Port already in use

If port 3000, 5432, or 6379 is already in use on your host:

1. Edit `.devcontainer/docker-compose.yml`
2. Change the port mapping (e.g., `"3001:3000"` instead of `"3000:3000"`)
3. Rebuild the container

## Cleaning Up

### Remove all containers and volumes

```bash
# From outside the container
docker-compose -f .devcontainer/docker-compose.yml down -v
```

### Rebuild from scratch

1. `Dev Containers: Rebuild Container` (from VS Code)
2. Or manually:
   ```bash
   docker-compose -f .devcontainer/docker-compose.yml down -v
   docker-compose -f .devcontainer/docker-compose.yml build --no-cache
   ```

## Additional Resources

- [VS Code Dev Containers Documentation](https://code.visualstudio.com/docs/devcontainers/containers)
- [Crystal Language Documentation](https://crystal-lang.org/docs/)
- [CrystalShards.org README](../README.md)
