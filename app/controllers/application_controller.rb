class ApplicationController < ActionController::Base
  # Para permitir los parámetros adicionales en la creación de un usuario (registro)
  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  def configure_permitted_parameters
    # Campos :name y :phone en el formulario de registro
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name, :phone])

    # Campos name y phone para actualizar el perfil del usuario
    devise_parameter_sanitizer.permit(:account_update, keys: [:name, :phone])
  end


  # Redirige al dashboard correspondiente después de iniciar sesión
  #def after_sign_in_path_for(resource)
  #  if resource.is_a?(Student)
  #    root_path # Redirige al dashboard de estudiantes
  #  elsif resource.is_a?(Proffesor)
  #    teacher_dashboard_path # Redirige al dashboard de profesores
  #  end
  #end

end