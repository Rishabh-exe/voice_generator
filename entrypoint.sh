#!/bin/bash
set -e

# Optional: wait for DB to be ready
sleep 5

# Start Sidekiq
bundle exec sidekiq -C config/sidekiq.yml
