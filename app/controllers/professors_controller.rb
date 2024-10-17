class ProfessorsController < ApplicationController

  before_action :authenticate_professor!, only: [:show]

  def profile
    if professor_signed_in?
      @user = Professor.find(current_professor.id)
    else
      redirect_to '/professors/sign_in'
    end
  end

  def courses
    if professor_signed_in?
      @courses = Course.where(professor_id: current_professor.id).all
    else
      redirect_to '/professors/sign_in'
    end
  end

  def edit
    @user = Professor.find(current_professor.id)
  end

  def update
    @user = Professor.find(current_professor.id)
    if @user.update(professor_params)
      redirect_to professor_profile_path, notice: "Updated"
    else
      render :edit, status: :unprocessable_entity 
    end
  end

  private
  def professor_params
    params.require(:professor).permit(:name, :description, :profile_image, :phone, :email)
  end
end
