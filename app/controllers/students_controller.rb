class StudentsController < ApplicationController

  include Authorizations

  before_action :admin_or_student, only: [:edit, :update, :destroy]
  def profile
    @user = current_student
    @display_personal_info = true
  end

  def edit
    @user = current_student
  end

  def update
    @user = current_student
    if @user.update(student_params)
      redirect_to student_profile_path, notice: "Updated"
    else
      render :edit, status: :unprocessable_entity 
    end
  end

  def destroy
    if current_student # student deleting their own account
      @user = current_student
    else # admin
      @user = Student.find(params[:id])
    end 
    
    @user.destroy

    
  end

  private
  def student_params
    params.require(:student).permit(:name, :description, :profile_image, :phone, :email)
  end
end
