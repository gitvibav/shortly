Rails.application.routes.draw do
  resources :short_urls, only: [ :create ]

  get "/:code", to: "short_urls#redirect_to_original"
end
