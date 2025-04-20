# frozen_string_literal: true

Rails.application.routes.draw do
  # Devise authentication
  devise_for :users

  # Health check
  get 'up' => 'rails/health#show', as: :rails_health_check

  # Root and Lighthouse index
  root to: redirect('/lighthouse')
  get 'lighthouse', to: 'lighthouse#index', as: 'lighthouse'
  get 'lighthouse/search', to: 'lighthouse#search', as: 'lighthouse_search'

  # Cart routes (replacing: resource :cart)
  get  'cart',          to: 'carts#show',     as: 'cart'
  post 'cart/checkout', to: 'carts#checkout', as: 'checkout_cart'

  # Cart items routes (replacing: resources :cart_items)
  post   'cart_items',      to: 'cart_items#create',  as: 'cart_items'
  delete 'cart_items/:id',  to: 'cart_items#destroy', as: 'cart_item'

  # Orders (replacing: resources :orders)
  get 'orders',      to: 'orders#index', as: 'orders'
  get 'orders/:id', to: 'orders#show', as: 'order'
end
