Rails.application.routes.draw do
  # 🔑 Admin routes within the "admins" namespace
  namespace :admins do
    get "school_classes/index"
    # 📊 Route for displaying the admin dashboard
    get 'dashboard', to: 'dashboard#show', as: :dashboard # ✅ Explicit and correct way to define this route

    # 👩‍🎓 Student management routes for admins (index, new, and create actions)
    resources :students, only: [:index, :new, :create, :edit, :update, :destroy]
    resources :students do
      collection do
        get :export_pdf
      end
    end

    # 👩‍🎓 Teacher management routes for admins (index, new, and create actions)
    resources :teachers, only: [:index, :new, :create, :edit, :update, :destroy]
    resources :teachers do
      collection do
        get :export_pdf
      end
    end

    # 👩‍🎓 School class management routes for admins (index, new, and create actions)
    resources :school_classes, only: [:index, :new, :create, :edit, :update, :destroy]
    resources :school_classes do
      collection do
        get :export_pdf
      end
    end
  end

  # 👩‍🏫 Devise routes for teachers, with custom registration controller
  devise_for :teachers, controllers: { registrations: 'teachers/registrations' }

  # 👨‍👩‍👧 Devise routes for guardians, with custom registration controller
  devise_for :guardians, controllers: { registrations: 'guardians/registrations' }

  # 👨‍🎓 Devise routes for students, with custom registration controller
  devise_for :students, controllers: { registrations: 'students/registrations' }

  # 🧑‍💼 Devise routes for admins, with custom registration controller
  devise_for :admins, controllers: { registrations: 'admins/registrations' }

  # 🏥 Health check route to confirm the app is up and running (useful for load balancers and uptime monitoring)
  get "up" => "rails/health#show", as: :rails_health_check

  # 🌐 (Optional) PWA routes for Progressive Web App (link manifest and service worker)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # 🏠 Defines the root path route of the application ("/")
  root to: "auth#show"
end