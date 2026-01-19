# Gemfile
source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

gem 'rails', '~> 7.0.8'
gem 'sqlite3', '~> 1.4'
gem 'puma', '~> 5.0'
gem 'jbuilder'
gem 'bcrypt', '~> 3.1.7'
gem 'tzinfo-data', platforms: [:windows, :jruby]
gem 'bootsnap', require: false

group :development, :test do
  gem 'rspec-rails'
  gem 'factory_bot_rails'
  gem 'byebug', platforms: [:mri, :windows]
end

group :development do
  gem 'listen', '~> 3.10'
  gem 'spring'
  gem 'letter_opener'
end