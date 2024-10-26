class MailboxesController < ApplicationController

  before_action :authorize_user, only: [:show]

  # GET /mailboxes/:id
  def show
    @mailbox = Mailbox.find(params[:id])
    @course = Course.find(@mailbox.course_id)
  end


  private


  def authenticate_user
    if professor_signed_in? or student_signed_in?
      return true
    else
      return false
    end
  end

  def authorize_user
    if authenticate_user
      @course = Course.find(Mailbox.find(params[:id]).course_id)
  
      if professor_signed_in?
        unless current_professor == @course.professor
          redirect_to courses_path, alert: "Solo puedes ver los anuncios de tu curso."
        end
      elsif student_signed_in?
        unless CourseStudent.where(student_id: current_student.id, course_id: @course.id).exists?
          redirect_to courses_path, alert: "Solo puedes ver los anuncios de tu curso."
        end
      end

    else
      redirect_to root_path, alert: 'No estás autorizado para realizar esta acción.'
    end
    
  end

end
