# frozen_string_literal: true

class Students::SessionsController < Devise::SessionsController
  # before_action :configure_sign_in_params, only: [:create]

  layout 'reg_session'

  before_action :check_professor_signed_in, only: [:new, :create]

  private

  def check_professor_signed_in
    if professor_signed_in?
      redirect_to root_path, alert: "Ya haz ingresado como Profesor. Cierra sesión primero para iniciar como Alumno."
    end
  end


  # GET /resource/sign_in
  # def new
  #   super
  # end

  # POST /resource/sign_in
  # def create
  #   super
  # end

  # DELETE /resource/sign_out
  # def destroy
  #   super
  # end

  # protected

  # If you have extra params to permit, append them to the sanitizer.
  # def configure_sign_in_params
  #   devise_parameter_sanitizer.permit(:sign_in, keys: [:attribute])
  # end
end
