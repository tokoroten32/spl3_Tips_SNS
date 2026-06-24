Rails.application.routes.draw do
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
