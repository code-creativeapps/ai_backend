Rails.application.routes.draw do
  # Sidekiq dashboard (protect later with auth)
  require 'sidekiq/web'
  mount Sidekiq::Web => '/sidekiq'
end
