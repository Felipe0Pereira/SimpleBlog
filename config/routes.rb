Rails.application.routes.draw do
  resources :users, only: [:new, :create, :edit]

  get "/login", to: "sessions#new"
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  get "/profile/edit", to: "profiles#edit", as: :edit_profile
  get "/profile/:username", to: "profiles#show", as: :profile
  patch "/profile", to: "profiles#update", as: :update_profile
  
  resources :posts do
    resources :comments, only: [:create]
  end

  root "posts#index"
end