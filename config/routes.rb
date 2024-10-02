Rails.application.routes.draw do
  get 'home/index'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
  # root "articles#index"
  root "home#index"

  # --------- KAEL CHANGES ----------------

  # RUTAS PROFESOR.
  # resources :professors

  # RUTAS CURSO.
  resources :courses

  # RUTAS TEST.
  resources :tests

  # RUTAS QUESTIONS.
  resources :questions

  # RUTAS ALTERNATIVES.
  resources :alternatives

  # RUTAS COURSESTUDENT

  resources :course_students

  # RUTAS REQUEST
  resources :requests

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
