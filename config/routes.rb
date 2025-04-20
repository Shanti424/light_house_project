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

  # Cart system
  resource :cart, only: [:show] do
    post :checkout   # POST /cart/checkout → carts#checkout
  end
  resources :cart_items, only: [:create, :destroy]

  # Orders
  resources :orders, only: [:show]  # GET /orders/:id → orders#show
end
