# frozen_string_literal: true

Rails.application.routes.draw do
  devise_for :users

  get 'up' => 'rails/health#show', as: :rails_health_check

  # Root and Lighthouse index
  root to: redirect('/lighthouse')
  get 'lighthouse', to: 'lighthouse#index', as: 'lighthouse'

  # Search route
  get 'lighthouse/search', to: 'lighthouse#search', as: 'lighthouse_search'

  # Cart
  post 'cart/add', to: 'cart#add', as: 'cart_add'
end
