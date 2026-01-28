Rails.application.routes.draw do
  # Daily view as root
  root "daily#index"
  get "daily", to: "daily#index"
  get "daily/:date", to: "daily#index", as: :daily_date

  # Tasks CRUD
  resources :tasks, only: [:create, :update, :destroy] do
    member do
      patch :toggle_complete
      patch :move
    end
  end

  # Projects
  resources :projects, only: [:index, :show, :create, :destroy]

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
