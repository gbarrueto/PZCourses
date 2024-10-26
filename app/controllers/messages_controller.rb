class MessagesController < ApplicationController

  before_action :authenticate_professor!, only: [:new, :create]

  # GET /messages/new
  def new 
    @message = Message.new
    @mailbox = Mailbox.find(params[:mailbox_id])
  end

  # POST /messages
  def create
    @message = current_professor.messages.build(message_params)
    @message.mailbox_id = params[:mailbox_id]
    @message.date = Date.today
    if @message.save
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
