Rails.application.routes.draw do
  get 'home/index'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
  # root "articles#index"
  root "home#index"


  # --------- KAEL CHANGES ----------------
  # RUTAS CURSO, TESTS Y SECCIONES
  resources :courses do
    resources :tests, only: [:index, :show]
    resources :sections do
      member do
        delete 'destroy_file/:file_id', to: 'sections#destroy_file', as: 'destroy_file'
      end
    end
  end

  # RUTA CURSO

  get 'courses/:id/students', to: 'courses#students', as: 'course_alumni'

  # RUTAS COURSESTUDENT

  resources :course_students

  # RUTAS REQUEST
  resources :requests

  # RUTAS REVIEW

  resources :reviews

  # RUTAS TEST HISTORIAl
  
  resources :test_historials, only: [:new, :create, :show, :destroy]

  resources :mailboxes
  resources :messages

  # STUDENT Y PROFESOR
  get 'students/edit', to: 'students#edit', as: 'edit_student_profile'
  get 'students/profile', to: 'students#profile', as: 'student_profile'
  patch 'students/update', to: 'students#update', as: 'update_student_profile'

  get 'professors/profile', to: 'professors#profile', as: 'professor_profile'
  get 'professors/edit', to: 'professors#edit', as: 'edit_professor_profile'
  get 'professors/courses', to: 'professors#courses', as: 'professor_courses'
  patch 'professors/update', to: 'professors#update', as: 'update_professor_profile'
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
  
    # resources :students
   
    devise_for :administrators, skip: [:mailer, :confirmations], controllers: {
      sessions: 'administrators/sessions',
      registrations: 'administrators/registrations',
      passwords: 'administrators/passwords',
      confirmations: 'administrators/confirmations',
      unlocks: 'administrators/unlocks'
    }


  # DELETE STUDENT

  delete 'students/:id', to: 'students#destroy'

  # DELETE PROFESSOR

  delete 'professors/:id', to: 'professors#destroy'
  
  # RUTAS ADMIN

  get 'administrators/panel', to: 'administrators#panel', as: 'administrator_panel'

  # Listas

  get 'administrators/panel/students', to: 'administrators#students', as: 'administrator_students'
  get 'administrators/panel/professors', to: 'administrators#professors', as: 'administrator_professors'
  get 'administrators/panel/courses', to: 'administrators#courses', as: 'administrator_courses'
  get 'administrators/panel/reviews', to: 'administrators#reviews', as: 'administrator_reviews'
  get 'administrators/panel/sections', to: 'administrators#sections', as: 'administrator_sections'
  get 'administrators/panel/student_courses', to: 'administrators#student_courses', as: 'administrator_student_courses'
  get 'administrators/panel/mailboxes', to: 'administrators#mailboxes', as: 'administrator_mailboxes'
  # Editar

  get 'students/profile/:id', to: 'administrators#student_profile', as: 'admin_student_profile'
  get 'professors/profile/:id', to: 'administrators#professor_profile', as: 'admin_professor_profile'
  get 'students/edit/:id', to: 'administrators#student_edit', as: 'admin_student_edit'
  get 'professors/edit/:id', to: 'administrators#professor_edit', as: 'admin_professor_edit'

  # Actualizar

  patch 'students/update/:id', to: 'administrators#student_update', as: 'admin_student_update'
  patch 'professors/update/:id', to: 'administrators#professor_update', as: 'admin_professor_update'

  # Eliminar

  delete 'administrators/panel/students/:id', to: 'administrators#destroy_student', as: 'destroy_student'
  delete 'administrators/panel/professors/:id', to: 'administrators#destroy_professor', as: 'destroy_professor'
  delete 'administrators/panel/courses/:id', to: 'administrators#destroy_course', as: 'destroy_course'
  delete 'administrators/panel/reviews/:id', to: 'administrators#destroy_review', as: 'destroy_review'
  delete 'administrators/panel/sections/:id', to: 'administrators#destroy_section', as: 'destroy_section'
  delete 'administrators/panel/student_courses/:id', to: 'administrators#destroy_student_course', as: 'destroy_student_course'

  # ruta para el perfil de usuario

  get ':role/profile/:id', to: 'application#user_profile', as: 'user_profile'
  

end
