<!-- Prerequisites

Ruby >= 3.x

Rails >= 7.x

Node.js >= 18.x

Yarn (for assets and TailwindCSS compilation)

Docker (optional, for Postgres, Redis, Sidekiq, and MinIO) -->

# Install Ruby gems

bundle install

# Install Node (if not already installed)

node -v # check version

# If not installed, download from https://nodejs.org/

# Install Yarn (if missing)

npm install -g yarn

# Install TailwindCSS (first-time setup)

rails tailwindcss:install

# Precompile assets

bin/rails assets:precompile

# Install PostgreSQL

rails db:create
rails db:migrate

# Redis Setup

Install Redis

redis-server

<!-- Ensure Redis is running -->

# Start Sidekiq locally

bundle exec sidekiq -C config/sidekiq.yml

# Start MinIO:

docker run -d --name minio \ -p 9002:9000 -p 9003:9001 \ -e MINIO_ROOT_USER=minioadmin \ -e MINIO_ROOT_PASSWORD=minioadmin \ minio/minio server /data --console-address ":9001"

# make sure to create a voice-bucket on minio through minio-console

http://localhost:9003

create voice-bucket bucket
