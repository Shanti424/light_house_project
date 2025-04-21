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
  get 'lighthouse', to: 'lighthouse#index', as: 'home'
  get '/vendor', to: 'lighthouses#index', as: 'vendor'
  get '/lighthouses', to: 'lighthouses#index', as: 'lighthouses'
  get '/lighthouses/new', to: 'lighthouses#new', as: 'new_lighthouse'
  post '/lighthouses', to: 'lighthouses#create'

  get '/lighthouses/:id', to: 'lighthouses#show', as: 'lighthouse'
  get '/lighthouses/:id/edit', to: 'lighthouses#edit', as: 'edit_lighthouse'
  patch '/lighthouses/:id', to: 'lighthouses#update'
  put '/lighthouses/:id', to: 'lighthouses#update'
  delete '/lighthouses/:id', to: 'lighthouses#destroy'


  #routes for scavenger hunt
  get 'hunt', to: 'hunt#index', as: 'hunt' #three options page
  get 'hunt/register', to: 'hunt#register_lighthouse', as: 'register_hunt' # view all your lighthouse that can be registered
  post 'hunts/register', to: 'hunt#register', as: 'register' # register for hunt


  # get 'hunts/registered', to: 'hunt#registered', as: 'registered' # view registered lighthouse page
  
  
  # get 'leaderboard', to: 'leaderboard#index', as: 'leaderboard'
end
