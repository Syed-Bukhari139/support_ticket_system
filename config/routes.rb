Rails.application.routes.draw do
  devise_for :users

  root "dashboard#index"

  resources :tickets do
  resources :comments, only: [:create]
end

  get "dashboard/index"
end