FROM ruby:3.2

# Install required packages only
RUN apt-get update -qq && \
    apt-get install -y \
      curl \
      gnupg \
      nodejs \
      postgresql-client

WORKDIR /app

COPY Gemfile Gemfile.lock ./

# Skip native gem compilation where possible
RUN bundle config set force_ruby_platform true
RUN bundle install

COPY . .

ENTRYPOINT ["/app/entrypoint.sh"]
