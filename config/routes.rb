
Rails.application.routes.draw do
  # Cadastro e login
  get "/signup", to: "users#new"
  post "/users", to: "users#create"

  get "/login", to: "sessions#new"
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  # Links
  resources :links

  # Redirecionamento
  get "/r/:code", to: "redirect#show", as: :short

  root "sessions#new"
end
