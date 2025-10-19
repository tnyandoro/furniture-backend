Rails.application.routes.draw do
  # API namespace for versioning
  namespace :api do
    namespace :v1 do
      resources :products  # GET /api/v1/products, etc.

      # Auth: Signup + profile
      resources :users, only: [:create, :show]

      # Shopping flow: Carts with nested LineItems
      resources :carts do
        resources :line_items, only: [:create, :update, :destroy], shallow: true
      end

      # Orders: User's history + checkout (nested LineItems for post-checkout edits)
      resources :orders, only: [:index, :create] do
        resources :line_items, only: [:update, :destroy], shallow: true
      end
    end
  end

  # Health check (outside API)
  get "up" => "rails/health#show"
end