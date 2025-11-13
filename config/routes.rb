Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      post 'emails', to: 'emails#create'
      get 'emails/status/:id', to: 'emails#status'
    end
  end
end