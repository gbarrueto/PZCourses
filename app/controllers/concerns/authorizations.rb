module Authorizations
  def block_total_access
    redirect_to root_path, alert: 'No estás autorizado para realizar esta acción.'
  end

  def no_one_logged
    if current_student || current_professor || current_administrator
      redirect_to root_path, alert: 'Ya has iniciado sesión.'
    end
  end
end