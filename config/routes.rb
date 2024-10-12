Rails.application.routes.draw do
  get 'home/index'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
  # root "articles#index"
  root "home#index"


  # --------- KAEL CHANGES ----------------
  # RUTAS CURSO Y TESTS.
  resources :courses do
    resources :tests, only: [:index, :show]
  end

  # RUTAS COURSESTUDENT

  resources :course_students

  # RUTAS REQUEST
  resources :requests

  # RUTAS REVIEW

  resources :reviews

  get 'students/profile', to: 'students#profile', as: 'student_profile'
  get 'professors/profile', to: 'professors#profile', as: 'professor_profile'
  
  # devise
  
  devise_for :students, controllers: {
    sessions: 'students/sessions',
    registrations: 'students/registrations',
    passwords: 'students/passwords',
    confirmations: 'students/confirmations',
    unlocks: 'students/unlocks'
  }

  devise_for :professors, controllers: {
    sessions: 'professors/sessions',
    registrations: 'professors/registrations',
    passwords: 'professors/passwords',
    confirmations: 'professors/confirmations',
    unlocks: 'professors/unlocks'
  }
 
end
