Rails.application.routes.draw do
  resources :products  # Already there—index/show/create/etc. for furniture listings

  # Auth: Signup + profile (add login later)
  resources :users, only: [:create, :show]

  # Shopping flow: Carts with nested LineItems
  resources :carts do
    resources :line_items, only: [:create, :update, :destroy], shallow: true
  end

  # Orders: User's history + checkout (nested LineItems for post-checkout edits)
  resources :orders, only: [:index, :create] do
    resources :line_items, only: [:update, :destroy], shallow: true
  end

  # Health check
  get "up" => "rails/health#show"
end