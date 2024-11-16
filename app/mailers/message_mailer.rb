class MessageMailer < ApplicationMailer
  default from: 'notifications@example.com'

  def send_announcement
    @professor_name = params[:professor_name]
    @course_title = params[:course_title]
    @course_url = "https://pzcourses.onrender.com/courses/#{params[:course_id]}"
    mail(to: params[:student_email], subject: "Anuncio en [ #{@course_title} ]")
  end

end
