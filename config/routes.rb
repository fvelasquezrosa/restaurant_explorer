Rails.application.routes.draw do
  root "pages#home"

  get "about", to: "pages#about"

  resources :restaurants, only: [:index, :show]
  resources :categories, only: [:show]
  resources :features, only: [:show]
end