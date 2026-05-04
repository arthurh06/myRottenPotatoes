Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check
  resources :movies
  root "movies#index"
  post 'movies/search_tmdb'

end
