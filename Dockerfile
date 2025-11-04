FROM ruby:3.1.3

RUN apt-get update -y && apt-get install -y build-essential nodejs postgresql-client
WORKDIR /app

# Do NOT set RAILS_ENV here; it’s a runtime concern
COPY Gemfile Gemfile.lock ./
RUN bundle install

COPY . .

# Only precompile in production
RUN bash -lc 'if [ "$RAILS_ENV" = "production" ]; then bundle exec rake assets:precompile; else echo "skip assets in $RAILS_ENV"; fi'

CMD ["bundle", "exec", "puma", "-C", "config/puma.rb"]