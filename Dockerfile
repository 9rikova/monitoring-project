FROM ruby:3.3.6-alpine

RUN apk add --no-cache \
    build-base \
    sqlite \
    sqlite-dev \
    libffi-dev \
    bash \
    git \
    curl \
    zlib-dev \
    libxml2-dev \
    libxslt-dev

ENV TZ=Europe/Moscow
RUN apk add --no-cache tzdata

ENV BUNDLE_PATH=/usr/local/bundle

WORKDIR /app

COPY Gemfile Gemfile.lock ./
RUN export BUNDLER_VERSION=$(cat Gemfile.lock | grep -A 1 "BUNDLED WITH" | sed -n '2p' | tr -d [:blank:]) && \
    gem install bundler -v $BUNDLER_VERSION --no-document && \
    bundle config set deployment 'true'


RUN bundle install

COPY . .

ENV RAILS_ENV=development

EXPOSE 3000

CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0"]