class StudentsController < ApplicationController

  before_action :authenticate_student!, only: [:profile, :edit, :update, :destroy]

  def profile
    if student_signed_in?
      @user = Student.find(current_student.id)
    else
      redirect_to '/students/sign_in'
    end
  end

  def edit
    @user = Student.find(current_student.id)
  end

  def update
    @user = Student.find(current_student.id)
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
