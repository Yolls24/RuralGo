Rails.application.routes.draw do
  namespace :admin do
    get "dashboard/index"
  end
  devise_for :users, controllers: {
  registrations: "users/registrations"
}
  root "pages#home"
  get "concept", to: "pages#concept"
  get "services", to: "pages#services"
  get "conciergerie", to: "pages#conciergerie"
  get "rdv", to: "pages#rdv"

  # Ressources services
  resources :service_requests, only: [:index, :show, :new, :create]

  # Paiement Stripe
  resources :payments, only: [:create]

  # Webhook Stripe
  post "/webhooks/stripe", to: "webhooks#stripe"
end

