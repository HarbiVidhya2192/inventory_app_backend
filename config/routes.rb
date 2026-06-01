Rails.application.routes.draw do
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
  # root "articles#index"
  resources :products
  namespace :api do
    namespace :v1 do
      resources :products
    end
  end
end

# Rails.application.routes.draw do
#   namespace :api do
#     namespace :v1 do
#       resources :products
#     end
#   end
# end