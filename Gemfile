# frozen_string_literal: true

source "https://rubygems.org"

gemspec

group :development do
  gem "bundler-audit"
  gem "rake"
  gem "rbs"
  gem "rubocop"
  gem "sorbet"
  gem "steep"
  gem "syntax_tree"
  gem "syntax_tree-rbs", github: "ruby-syntax-tree/syntax_tree-rbs", branch: "main"
  gem "tapioca"
end

group :development, :test do
  gem "async"
  gem "minitest"
  gem "minitest-focus"
  gem "minitest-hooks"
  gem "minitest-proveit"
  gem "minitest-rg"
  # Opt-in, and kept out of Gemfile.lock: the versions without known
  # vulnerabilities need Ruby 3.3+, and this repository supports 3.2.
  gem "simplecov", "~> 1.3", ">= 1.3.3" if ENV["COVERAGE"] == "1"
  gem "webmock"
end

group :development, :docs do
  gem "redcarpet"
  gem "webrick"
  gem "yard"
end
