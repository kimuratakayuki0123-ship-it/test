Rails.application.routes.draw do
  root "dashboard#index"

  resources :children do
    resources :guardians, shallow: true
    resources :support_records, shallow: true
    resources :health_records, shallow: true
  end

  get "support_records", to: "support_records#index", as: :support_records
  get "support_records/new", to: "support_records#new", as: :new_support_record
  get "health_records", to: "health_records#index", as: :health_records
  get "health_records/new", to: "health_records#new", as: :new_health_record

  get "up" => "rails/health#show", as: :rails_health_check
end
