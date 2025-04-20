# frozen_string_literal: true

Rails.application.routes.draw do
  devise_for :vendors
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get 'up' => 'rails/health#show', as: :rails_health_check


  # resources :lighthouses

  # root to: 'lighthouses#index'
  root to: redirect('/lighthouse')
  get 'lighthouse', to: 'lighthouse#index', as: 'lighthouse'
  get '/vendor', to: 'lighthouses#index', as: 'vendor'
  get '/lighthouses', to: 'lighthouses#index', as: 'lighthouses'
  get '/lighthouses/new', to: 'lighthouses#new', as: 'new_lighthouse'
  post '/lighthouses', to: 'lighthouses#create'

  get '/lighthouses/:id', to: 'lighthouses#show', as: 'lighthouse'
  get '/lighthouses/:id/edit', to: 'lighthouses#edit', as: 'edit_lighthouse'
  patch '/lighthouses/:id', to: 'lighthouses#update'
  put '/lighthouses/:id', to: 'lighthouses#update'
  delete '/lighthouses/:id', to: 'lighthouses#destroy'
  # get '/lighthouses/:id', to: 'lighthouses#show', as: 'lighthouse'
  # get '/lighthouses/:id/edit', to: 'lighthouses#edit', as: 'edit_lighthouse'
  # patch '/lighthouses/:id', to: 'lighthouses#update'
  # put '/lighthouses/:id', to: 'lighthouses#update'
  # delete '/lighthouses/:id', to: 'lighthouses#destroy'
  # Defines the root path route ("/")
  # root "posts#index"


end
