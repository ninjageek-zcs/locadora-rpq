Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "filmes#index"

  resources :clientes
  resources :filmes
  resources :locacoes, only: %i[index new create] do
    member do
      patch :devolver
    end
  end
end
