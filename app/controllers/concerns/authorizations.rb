module Authorizations
  def block_total_access
    redirect_to root_path, alert: 'No estás autorizado para realizar esta acción.'
  end

  def user_logged
    unless current_student || current_professor || current_administrator
      redirect_to root_path, alert: 'Debes iniciar sesión.'
    end
  end

  def no_one_logged
    if current_student || current_professor || current_administrator
      redirect_to root_path, alert: 'Ya has iniciado sesión.'
    end
  end

  def admin_or_professor
    unless current_administrator || current_professor
      block_total_access
    end
  end

  def admin_or_student
    unless current_administrator || current_student
      block_total_access
    end
  end

  def admin_only
    unless current_administrator
      block_total_access
    end
  end
  

end