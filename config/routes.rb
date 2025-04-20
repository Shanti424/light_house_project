# frozen_string_literal: true

Rails.application.routes.draw do
  get 'orders/show'
  # Devise authentication
  devise_for :users

  # Health check
  get 'up' => 'rails/health#show', as: :rails_health_check

  # Root and Lighthouse index
  root to: redirect('/lighthouse')
  get 'lighthouse', to: 'lighthouse#index', as: 'lighthouse'
  get 'lighthouse/search', to: 'lighthouse#search', as: 'lighthouse_search'

  # Cart routes
  resource :cart, only: [:show]                      # singular resource: /cart
  resources :cart_items, only: [:create, :destroy]   # RESTful routes for cart items
end
