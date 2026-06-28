Rails.application.routes.draw do
  get "login" => "users#login"
  get "users/index" => "users#index"
  get "users/:id/edit" => "users#edit"
  get "users/:id" => "users#show"
  get "/signup" => "users#new"

  post "users/create" => "users#create"
  post "users/:id/update" => "users#update"
  post "login" => "users#login"

  get "/tips/index" => "tips#index"
  get "/tips/new" => "tips#new"
  get "tips/:id/edit" => "tips#edit"
  get "/tips/:id" => "tips#show"

  post "/tips/create" => "tips#create"
  post "/tips/:id/update" => "tips#update" 
  post "/tips/:id/destroy" => "tips#destroy"
 
  get "/" => "home#top"
  get "about" => "home#about"

end
