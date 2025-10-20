Rails.application.routes.draw do
  # Root route: Health message at /
  root "api/v1/health#show"  # Renders JSON status message

  # API namespace for versioning
  namespace :api do
    namespace :v1 do
      resources :products

      # Auth: Signup + login + profile
      resources :users, only: [:create, :show]
      post 'sessions', to: 'sessions#create'  # Add login endpoint: POST /api/v1/sessions

      # Shopping flow: Carts with nested LineItems
      resources :carts do
        resources :line_items, only: [:create, :update, :destroy], shallow: true
      end

      # Orders: User's history + checkout (nested LineItems for post-checkout edits)
      resources :orders, only: [:index, :create] do
        resources :line_items, only: [:update, :destroy], shallow: true
      end

      # Health check inside API
      resources :health, only: [:show]
    end
  end

  # Legacy health check
  get "up" => "rails/health#show"
end