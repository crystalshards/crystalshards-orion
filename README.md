# CrystalShards.org

[![CI](https://github.com/crystalshards/crystalshards-orion/actions/workflows/ci.yml/badge.svg)](https://github.com/crystalshards/crystalshards-orion/actions/workflows/ci.yml)
[![Deploy to Railway](https://github.com/crystalshards/crystalshards-orion/actions/workflows/deploy-railway.yml/badge.svg)](https://github.com/crystalshards/crystalshards-orion/actions/workflows/deploy-railway.yml)

CrystalShards.org is a multi-site index for crystalshards hosted all over the
public internet. It aims to grow the community and expose useful tools to Crystal
Application and Library developers.

## Development

### Using Dev Containers (Recommended)

The easiest way to get started is using VS Code Dev Containers:

1. Install [Docker Desktop](https://www.docker.com/products/docker-desktop)
2. Install [VS Code](https://code.visualstudio.com/) with the [Dev Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)
3. Clone this repository
4. Open in VS Code and click "Reopen in Container"

The dev container automatically sets up:
- Crystal 1.8.1 development environment
- PostgreSQL database
- Redis cache
- All dependencies installed
- Database migrations run
- Application built and ready to run

See [.devcontainer/README.md](.devcontainer/README.md) for detailed documentation.

### Manual Development Setup

To run crystalshards.org for local development you can use sentry.

To run the server:
```
./dev/sentry
```

To run the indexer:
```
./dev/sentry -c .sentry.job_runner.yml
```

**Prerequisites:**
- Crystal 1.8.1
- PostgreSQL
- Redis
- Required system libraries (see Dockerfile for complete list)

## Deployment

### Railway

This application is ready to deploy to Railway with minimal configuration.

See [RAILWAY_DEPLOYMENT.md](RAILWAY_DEPLOYMENT.md) for detailed deployment instructions.

**Quick Deploy:**
1. Click "Deploy on Railway" or create a new project from your GitHub repo
2. Add PostgreSQL and Redis databases
3. Set `GITHUB_TOKEN` environment variable
4. Deploy!

### GitHub Actions

This repository includes GitHub Actions workflows for:
- **Continuous Integration**: Automated testing and linting on every PR
- **Continuous Deployment**: Automatic deployment to Railway on push to main
- **Dependency Updates**: Automated dependency update PRs via Dependabot

See [.github/GITHUB_ACTIONS_SETUP.md](.github/GITHUB_ACTIONS_SETUP.md) for setup instructions.

## Roadmap

The following are roadmap items for the CrystalShards.org website. Contributors
are welcome.

* [x] Parity with the old CrystalShards.org
* [x] GitHub indexing
* [x] Dependency Linking
* [x] Search
* [x] Author Showcase
* [ ] Shard Donation Links
* [ ] GitLab indexing
* [ ] Bitbucket indexing
* [ ] Tags
* [ ] Hosted Shard Documentation

## Contributing

1. Fork it (<https://github.com/your-github-user/crystalshards.org/fork>)
2. Create your feature branch (`git checkout -b my-new-feature`)
3. Commit your changes (`git commit -am 'Add some feature'`)
4. Push to the branch (`git push origin my-new-feature`)
5. Create a new Pull Request

## Contributors

- [Jason Waldrip](https://github.com/jwaldrip)
