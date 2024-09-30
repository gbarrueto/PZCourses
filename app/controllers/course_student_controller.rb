class CourseStudentController < ApplicationController
  # Disable ActionController::InvalidAuthenticityToken (Can't verify CSRF token authenticity.)
  skip_before_action :verify_authenticity_token, only: [:abandon_course]

  # DELETE /coursestudent/:course_id/:student_id
  def abandon_course
    @course_student = CourseStudent.find_by( student_id: params[:student_id], course_id: params[:course_id] )

    if @course_student
      @course_student.destroy
      
      # course = Course.find(params[:course_id])
      # people_n = course.people_amount - 1
      # course.update(people_amount: people_n)
      render json: { message: "Course abandoned "}, status: :ok
    else
      render json: { message: "Course or student not found "}, status: :not_found
    end
  end

  def course_student_params
    params.require(:course_student).permit(:student_id, :course_id)
  end
  
end
