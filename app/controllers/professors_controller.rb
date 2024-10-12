class ProfessorsController < ApplicationController

  before_action :authenticate_professor!, only: [:show]

  def profile
    if professor_signed_in?
      @user = Professor.find(current_professor.id)
    else
      redirect_to '/professors/sign_in'
    end
  end
end
