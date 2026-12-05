Rails.application.routes.draw do
  root "tweets#index"

  get "hello", to: "pages#hello"

  devise_for :users

  resources :tweets do
    resources :likes, only: [:create, :destroy]
  end

  resources :calendar_shares, only: [:create, :destroy]

  get "shared_calendars/:user_id",
      to: "calendar_shares#show",
      as: :shared_calendar

end