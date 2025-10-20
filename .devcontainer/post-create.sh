#!/bin/bash
set -e

echo "🚀 Running post-create setup..."

# Navigate to workspace
cd /workspaces/crystalshards-orion

# Install Crystal dependencies
echo "📦 Installing Crystal dependencies..."
shards install

# Wait for PostgreSQL to be ready
echo "⏳ Waiting for PostgreSQL to be ready..."
until pg_isready -h postgres -U postgres; do
  echo "Waiting for PostgreSQL..."
  sleep 2
done

# Wait for Redis to be ready
echo "⏳ Waiting for Redis to be ready..."
until redis-cli -h redis ping; do
  echo "Waiting for Redis..."
  sleep 2
done

# Build the migrate tool
echo "🔨 Building migrate tool..."
shards build migrate

# Run database migrations
echo "🗄️  Running database migrations..."
./bin/migrate || echo "Note: Migrations may fail if database already exists"

# Build the application
echo "🔨 Building application..."
shards build web
shards build job_runner

echo "✅ Setup complete!"
echo ""
echo "📝 Next steps:"
echo "  - Run the web server: ./bin/web"
echo "  - Run the job runner: ./bin/job_runner"
echo "  - Or use the dev sentry: ./dev/sentry"
echo ""
echo "🌐 The web server will be available at http://localhost:3000"
