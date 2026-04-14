Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "tennis#index"
  
  # Tennis scoring routes
  get "tennis", to: "tennis#index"
  post "tennis/score", to: "tennis#update_score"
  post "tennis/reset", to: "tennis#reset_match", as: :tennis_reset_match
  post "tennis/new_game", to: "tennis#new_game"
  
  # Settings routes
  get "settings", to: "settings#index"
  post "settings/theme", to: "settings#update_theme"
end
