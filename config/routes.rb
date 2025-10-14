Rails.application.routes.draw do
  resources :typhoons, only: [ :index ]
  resources :regions, only: [ :index, :show, :create, :update, :destroy ]
  resources :events, only: [ :index, :show, :create, :update, :destroy ]
  resources :alerts, only: [ :index, :show, :create, :update, :destroy ]
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  get "/earthquakes", to: "earthquakes#index"
  get "/typhoons", to: "typhoons#index"

  # Defines the root path route ("/")
  # root "posts#index"
end
