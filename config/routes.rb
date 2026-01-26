Rails.application.routes.draw do
  root "products#index"

  resources :products
  resources :product_categories
  resources :producers
  resources :tags
  resources :customers
  resources :orders
  resources :order_items

  get "up" => "rails/health#show", as: :rails_health_check
end

