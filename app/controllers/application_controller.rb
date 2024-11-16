class ApplicationController < ActionController::Base
  layout 'application'

  # Para permitir los parámetros adicionales en la creación de un usuario (registro)
  before_action :configure_permitted_parameters, if: :devise_controller?

  def current_user
    current_student || current_professor || current_administrator
  end

  def user_profile
    @user = params[:role].capitalize.constantize.find(params[:id])
    route = params[:role].downcase + "s/profile"

    @display_personal_info = display_personal_info?

    render route
  end


  protected

  def configure_permitted_parameters
    # Campos :name y :phone en el formulario de registro
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name, :phone])

    # Campos name y phone para actualizar el perfil del usuario
    devise_parameter_sanitizer.permit(:account_update, keys: [:name, :phone])
  end

  def after_sign_in_path_for(resource)
    if resource.is_a?(Administrator)
      administrator_panel_path
    else
      root_path
    end
  end

  
  private

  def display_personal_info?
    unless current_administrator or current_user == @user
      return false
    end
    return true
  end

end