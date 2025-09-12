Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Ruta de salud (ya estaba)
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"

  # 👉 Aquí agregamos la API
  namespace :api do
    namespace :v1 do
      resources :neos, only: [:index, :show, :create]
    end
  end
end
