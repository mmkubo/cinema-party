Rails.application.routes.draw do

  scope module: :public do
    root to: "homes#top"
    get "mypage", to: "users#mypage", as: :mypage
    get "lobby", to: "homes#lobby", as: :lobby

    # 投稿・ユーザー検索
    get "search", to: "searches#search", as: :search

    # 新規登録
    get "users/sign_up", to: "registrations#new", as: :new_registration
    post "users", to: "registrations#create", as: :registration

    # ログイン・ログアウト
    get "users/sign_in", to: "sessions#new", as: :new_session
    post "users/sign_in", to: "sessions#create", as: :session
    post "users/guest_sign_in", to: "sessions#guest_login", as: :guest_session
    delete "users/sign_out", to: "sessions#destroy", as: :destroy_session

    # パスワード再設定
    resources :passwords, param: :token

    resources :movies, only: [:show, :index] do
      collection do
        get :search
       end

      resources :shouts, only: [:create]
      resources :notes, only: [:new, :create]
      resource :watch_plan, only: [:create, :destroy]
    end

    resources :shouts, only: [:destroy] do
      resource :shout_like, only: [:create, :destroy]
    end

    resources :notes, only: [:show, :edit, :update, :destroy] do
      resources :note_comments, only: [:create, :destroy]
    end

    resources :users, only: [:show, :edit, :update] do
      member do
        patch :withdraw
        get :follows
      end
      resource :relationship, only: [:create, :destroy]
    end

    # 映画Q&A
    resources :questions, only: [:index, :show, :create] do
      member do
        patch :resolve
      end

      resources :answers, only: [:create, :destroy]
    end
  end

  # 管理者側
  namespace :admin do
    root to: "movies#index"
    
    get "sign_in", to: "sessions#new", as: :new_session
    post "sign_in", to: "sessions#create", as: :session
    delete "sign_out", to: "sessions#destroy", as: :destroy_session

    resources :users, only: [:index, :show] do
      member do
        patch :withdraw
        patch :reactivate
      end
    end
    resources :movies
  end

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
