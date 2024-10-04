class RequestMailer < ApplicationMailer
  default from: 'notifications@example.com'

  def notify_request_to_professor
    @professor = params[:professor]
    @student = params[:student]
    @course = params[:course]
    @url = 'https://pzcourses.onrender.com/'
    @requests_url = 'https://pzcourses.onrender.com/requests'
    mail(to: @professor.email, subject: 'Solicitud ingreso a curso')
  end

  def student_request_status
    @request_status = params[:request_status]
    @professor_name = params[:professor_name]
    @student_name = params[:student_name]
    @course_title = params[:course_title]
    @courses_url = 'https://pzcourses.onrender.com/courses'
    @student_courses_url = 'https://pzcourses.onrender.com/course_students'
    mail(to: params[:student_email], subject: 'Estado de solicitud')
  end

end
