# frozen_string_literal: true

Rails.application.routes.draw do
  get 'users/account'
  get 'reviews/new'
  get 'reviews/create'
  devise_for :users, controllers: {
  sessions: 'users/sessions'
}

devise_for :vendors, controllers: {
  sessions: 'vendors/sessions'
}



  # Health check
  get 'up' => 'rails/health#show', as: :rails_health_check

  # resources :lighthouses
  # root to: 'lighthouses#index'
  root to: redirect('/lighthouse')
  get 'lighthouse/search', to: 'lighthouse#search', as: 'lighthouse_search'
  get 'lighthouse', to: 'lighthouse#index', as: 'home'
  get 'lighthouse/:id', to: 'lighthouse#detail', as: 'lighthouse_detail'
  get '/vendor', to: 'lighthouses#index', as: 'vendor'

  #vendor routes
  get '/lighthouses', to: 'lighthouses#index', as: 'lighthouses'
  get '/lighthouses/new', to: 'lighthouses#new', as: 'new_lighthouse'
  post '/lighthouses', to: 'lighthouses#create'
  get '/lighthouses/:id', to: 'lighthouses#show', as: 'lighthouse'
  get '/lighthouses/:id/edit', to: 'lighthouses#edit', as: 'edit_lighthouse'
  patch '/lighthouses/:id', to: 'lighthouses#update'
  put '/lighthouses/:id', to: 'lighthouses#update'
  delete '/lighthouses/:id', to: 'lighthouses#destroy'
  resources :wishlist_items, only: [:create, :destroy]
  get 'wishlist', to: 'wishlist_items#index', as: 'wishlist'
  delete 'account/delete', to: 'users#destroy', as: 'account_delete'



  # Routes for scavenger hunt
  get 'hunt', to: 'hunt#index', as: 'hunt'
  get 'hunt/register', to: 'hunt#register_lighthouse', as: 'register_hunt'
  post 'hunt/register', to: 'hunt#register', as: 'register' # Register for hunt
  get 'hunt/registered', to: 'hunt#view_registered', as: 'view_registered' # View registered lighthouse page

  # Routes for declaring visits
  get 'hunt/:id/declare', to: 'visit#declare', as: 'declare_visit' # Declare visit page
  post 'hunt/:id/declare', to: 'visit#create', as: 'create_visit' # Save visit declaration

  # Routes for leaderboard
  get 'hunt/leaderboard', to: 'visit#leaderboard', as: 'leaderboard' # Leaderboard page
  get 'hunt/leaderboard/images', to: 'visit#user_images', as: 'user_images' # All uploaded images page



  # Cart routes
  get  'cart',          to: 'carts#show',     as: 'cart'
  post 'cart/checkout', to: 'carts#checkout', as: 'checkout_cart'
  get 'cart/payment', to: 'carts#payment', as: 'payment_cart'

  # Cart items routes
  post   'cart_items',      to: 'cart_items#create',  as: 'cart_items'
  delete 'cart_items/:id',  to: 'cart_items#destroy', as: 'cart_item'

  # Orders
  get 'orders', to: 'orders#index', as: 'orders'
  get 'orders/:id', to: 'orders#show', as: 'order'

  # NEW review form for a specific lighthouse
  get '/lighthouses/:lighthouse_id/reviews/new', to: 'reviews#new', as: 'new_lighthouse_review'

  # CREATE review for a specific lighthouse
  post '/lighthouses/:lighthouse_id/reviews', to: 'reviews#create', as: 'lighthouse_reviews'
  delete '/lighthouses/:lighthouse_id/reviews/:id', to: 'reviews#destroy', as: 'lighthouse_review'

  # Define the route for 'Plan a Visit' page
  get 'lighthouses/:id/plan_visit', to: 'lighthouse#plan_visit', as: 'plan_visit'

  # Define the route to handle the 'Schedule a Visit' form submission
  post 'lighthouses/:id/schedule_visit', to: 'lighthouse#schedule_visit', as: 'schedule_visit'

  delete '/lighthouses/:id/cancel_visit', to: 'lighthouse#cancel_visit', as: 'cancel_visit'


  
  #account view page
  get 'account', to: 'users#account', as: 'account'
  get 'account/edit', to: 'users#account_edit', as: 'account_edit'
  put 'account/edit', to: 'users#account_update', as: 'account_update'



end
