Rails.application.routes.draw do
  resource :session
  resource :registration, only: [ :new, :create ]
  post "/rails/active_storage/direct_uploads", to: "direct_uploads#create"
  get "up" => "rails/health#show", as: :rails_health_check

  root "dashboard#show"
  resources :tools, only: [ :index, :show ]
  resources :themes, only: [ :show ]
  resources :commands, only: [ :index, :show ] do
    member do
      post :save
      delete :unsave
      post :add_to_workflow
    end
  end
  resources :saved_commands, only: [ :index ]
  resource :workflow, only: [ :show, :update ] do
    get :export
  end
  resources :workflow_steps, only: [ :update, :destroy ] do
    member do
      patch :move_up
      patch :move_down
    end
  end
end
