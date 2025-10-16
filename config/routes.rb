Rails.application.routes.draw do
  # Admin
  namespace :admin do
    root "dashboard#index" # /admin -> dashboard
    get "dashboard/index"

    # Admin peut gérer tous les utilisateurs
    resources :users, only: [:index, :show, :edit, :update, :destroy]

    # Admin peut gérer tous les rendez-vous
    resources :appointments, only: [:index, :edit, :update, :destroy]

    # Admin peut gérer toutes les demandes de service
    resources :service_requests, only: [:index, :edit, :update, :destroy]
  end

  # Devise pour les users
  devise_for :users, controllers: {
    registrations: "users/registrations"
  }

  # Pages publiques
  root "pages#home"
  get "concept", to: "pages#concept"
  get "services", to: "pages#services"
  get "conciergerie", to: "pages#conciergerie"

  # Mes rendez-vous (utilisateur)
  get "my_appointments", to: "appointments#index"

  # Ressources services publiques (création et consultation)
  resources :service_requests, only: [:index, :show, :new, :create]

  # Rendez-vous publiques (création et consultation)
  resources :appointments, only: [:new, :create, :index, :edit, :update, :destroy]

  # Paiement Stripe
  resources :payments, only: [:create]

  # Webhook Stripe
  post "/webhooks/stripe", to: "webhooks#stripe"
end



