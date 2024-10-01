class RequestMailer < ApplicationMailer
  default from: 'notifications@example.com'

  def notify_request_to_professor
    @professor = params[:professor]
    @student = params[:student]
    @course = params[:course]
    @url = 'http://localhost:3000/requests'
    mail(to: @professor.email, subject: 'Student requesting')
  end
end
