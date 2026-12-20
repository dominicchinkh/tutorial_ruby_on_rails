Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"

  #-------------------

  # we can tell Rails the root route should render the Products index action by adding this line:
  root "products#index"

  #-------------------
  # There are 4 common actions you will generally need for a resource: Create, Read, Update, Delete 
  # (CRUD). This translates to 8 typical routes:
  #     Index            - Shows all the records
  #     New              - Renders a form for creating a new record
  #     Create           - Processes the new form submission, handling errors and creating the record
  #     Show             - Renders a specific record for viewing
  #     Edit             - Renders a form for updating a specific record
  #     Update (full)    - Handles the edit form submission, handling errors and updating the entire 
  #                        record, and typically triggered by a PUT request
  #     Update (partial) - Handles the edit form submission, handling errors and updating specific 
  #                        attributes of the record, and typically triggered by a PATCH request
  #     Destroy          - Handles deleting a specific record

  # We can add routes for these CRUD actions with the following:
  #     get    "/products",          to: "products#index"
  #     get    "/products/new",      to: "products#new"
  #     post   "/products",          to: "products#create"
  #     get    "/products/:id",      to: "products#show"
  #     get    "/products/:id/edit", to: "products#edit"
  #     patch  "/products/:id",      to: "products#update"
  #     put    "/products/:id",      to: "products#update"
  #     delete "/products/:id",      to: "products#destroy"

  # To create all of the same CRUD routes, replace the above routes with this single line
  resources :products

end
