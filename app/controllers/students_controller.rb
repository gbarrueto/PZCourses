class StudentsController < ApplicationController

  before_action :authenticate_student!, only: [:profile, :edit, :update, :destroy]

  def profile
    @user = current_student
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
    @user = Student.find(current_student.id)
    if @user
      @user.destroy
    end
  end

  private
  def student_params
    params.require(:student).permit(:name, :description, :profile_image, :phone, :email)
  end
end
