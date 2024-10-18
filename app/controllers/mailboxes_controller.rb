class MailboxesController < ApplicationController

  # GET /mailboxes/:id
  def show
    @mailbox = Mailbox.find(params[:id])
    @course = Course.find(@mailbox.course_id)
  end

end
