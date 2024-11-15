class MessagesController < ApplicationController
  layout 'courses'

  before_action :authenticate_professor!, only: [:new, :create]

  # GET /messages/new
  def new 
    @message = Message.new
    @mailbox = Mailbox.find(params[:mailbox_id])
    @course = @mailbox.course
  end

  # POST /messages
  def create
    mailbox = Mailbox.find(params[:mailbox_id])
    @message = current_professor.messages.build(message_params)
    @message.mailbox_id = mailbox.id
    @message.date = Date.today
    if @message.save
      # Enviar email
      professor_name = mailbox.course.professor.name
      course_title = mailbox.course.title
      course_id = mailbox.course.id
      mailbox.course.students.each do |student|
        MessageMailer.with(professor_name: professor_name, student_email: student.email, 
                              course_title: course_title, course_id: course_id).send_announcement.deliver_later
      end
      redirect_to mailbox_path(params[:mailbox_id])
    else
      render :new, status: :unprocessable_entity
    end
  end


  private
  def message_params
    params.require(:message).permit(:mailbox_id, :body)
  end

end
