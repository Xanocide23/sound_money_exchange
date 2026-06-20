Rails.application.routes.draw do
  root "pages#home"

  # JSON feed for the hero spot ticker.
  resources :spot_prices, only: :index

  # Health check (Rails default).
  get "up" => "rails/health#show", as: :rails_health_check

  # --- Back office (after the client meeting) -------------------------------
  # Plan: authenticated, namespaced admin for inventory + transactions, with
  # customers synced from Zoho CRM. Sketch only — not built yet.
  #
  # namespace :admin do
  #   root "dashboard#show"
  #   resources :inventory_items
  #   resources :transactions       # buy / sell tickets, line items
  #   resources :customers, only: %i[index show]  # mirror of Zoho contacts
  # end
end
