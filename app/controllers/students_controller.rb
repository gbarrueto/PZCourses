class StudentsController < ApplicationController

  before_action :authenticate_student!, only: [:show]
  before_action :authorize_student, only: [:show]

  def profile
    if student_signed_in?
      @user = Student.find(current_student.id)
    else
      redirect_to '/students/sign_in'
    end
  end
end
