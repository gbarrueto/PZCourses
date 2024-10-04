class RequestMailer < ApplicationMailer
  default from: 'notifications@example.com'

  def notify_request_to_professor
    @professor = params[:professor]
    @student = params[:student]
    @course = params[:course]
    @url = 'http://localhost:3000/requests'
    mail(to: @professor.email, subject: 'Student requesting')
  end

  def student_request_status
    @request_status = params[:request_status]
    @student_name = params[:student_name]
    @course_title = params[:course_title]
    @url = 'http://localhost:3000/'
    mail(to: params[:student_email], subject: 'Request Status')
  end

end
