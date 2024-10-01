Rails.application.routes.draw do
  get 'home/index'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
  # root "articles#index"
  root "home#index"

  # --------- KAEL CHANGES ----------------

  # RUTAS PROFESOR.
  resources :professors

  # RUTAS CURSO.
  resources :courses

  # RUTAS TEST.
  resources :tests


  # CourseStudent requests
  resources :course_students

  # devise
  
  devise_for :students, controllers: {
    sessions: 'students/sessions',
    registrations: 'students/registrations',
    passwords: 'students/passwords',
    confirmations: 'students/confirmations',
    unlocks: 'students/unlocks'
  }
 
end
