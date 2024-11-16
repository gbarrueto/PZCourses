include Authorizations

class ProfessorsController < ApplicationController

  before_action :admin_or_professor, only: [:profile, :courses, :edit, :update, :destroy]
  
  def profile
    @user = current_professor
    @display_personal_info = true
  end

  def courses
    @courses_user = Course.where(professor_id: current_professor.id).all
    @display_request = false
    @display_abandon = false
    @display_add_review = false
    @display_info = false
    render 'layouts/my_courses'
  end

  def edit
    @user = current_professor
  end

  def update
    @user = current_professor
    if @user.update(professor_params)
      redirect_to professor_profile_path, notice: "Updated"
    else
      render :edit, status: :unprocessable_entity 
    end
  end

  def destroy
    if current_professor # professor deleting their own account
      @user = current_professor
    else # admin
      @user = Professor.find(params[:id])
    end

    @user.destroy

    
  end


  private
  def professor_params
    params.require(:professor).permit(:name, :description, :profile_image, :phone, :email)
  end

end
