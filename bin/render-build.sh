#!/usr/bin/env bash
# エラーが出たら、そこで止める
set -o errexit

bundle install
bundle exec rails assets:precompile
bundle exec rails assets:clean
bundle exec rails db:migrate
# サンプルデータを入れる（seeds.rb は、すでにデータがあれば何もしない）
bundle exec rails db:seed
