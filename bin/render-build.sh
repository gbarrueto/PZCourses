#!/usr/bin/env bash
# exit on error
set -o errexit

# Library for rendering images
# apt-get update && apt-get install -y libvips

bundle install
bundle exec rails assets:precompile
bundle exec rails assets:clean

echo "Ejecutando migraciones..."

# bundle exec rails db:migrate
bundle exec rails db:seed

echo "Migraciones terminadas"
