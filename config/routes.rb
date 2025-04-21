# frozen_string_literal: true

Rails.application.routes.draw do
  devise_for :vendors
  devise_for :users

  get 'up' => 'rails/health#show', as: :rails_health_check



  # resources :lighthouses

  # root to: 'lighthouses#index'
  root to: redirect('/lighthouse')
get 'lighthouse', to: 'lighthouse#index', as: 'home'
  get '/vendor', to: 'lighthouses#index', as: 'vendor'
  get '/lighthouses', to: 'lighthouses#index', as: 'lighthouses'
  get '/lighthouses/new', to: 'lighthouses#new', as: 'new_lighthouse'
  post '/lighthouses', to: 'lighthouses#create'
  get 'lighthouse/search', to: 'lighthouse#search', as: 'lighthouse_search'
  get '/lighthouses/:id', to: 'lighthouses#show', as: 'lighthouse'
  get '/lighthouses/:id/edit', to: 'lighthouses#edit', as: 'edit_lighthouse'
  patch '/lighthouses/:id', to: 'lighthouses#update'
  put '/lighthouses/:id', to: 'lighthouses#update'
  delete '/lighthouses/:id', to: 'lighthouses#destroy'

end
