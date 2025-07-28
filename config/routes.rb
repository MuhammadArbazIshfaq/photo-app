Rails.application.routes.draw do
  get "users/show"
  devise_for :users , controllers: { registrations: 'registration' }
  
  # Default root route for unauthenticated users
  root 'welcome#index'
  
  # Conditional roots for different user states
  authenticated :user do
    root to: 'images#feed', as: :authenticated_root
  end

  # When the user is NOT logged in → go to welcome index (this is now the default root)
  unauthenticated do
    root to: 'welcome#index', as: :unauthenticated_root
  end

  resources :images do
    resources :likes, only: [:create, :destroy]
    resources :comments, only: [:create]
    collection do
      get :feed
    end
  end
  
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
   resources :users, only: [:show]

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
