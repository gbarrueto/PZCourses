class MailboxesController < ApplicationController

  # GET /mailboxes/:id
  def show
    @mailbox = Mailbox.find(params[:id])
  end

end
