class ChatChannel < ApplicationCable::Channel
  def subscribed
    stream_from "chat_#{params[:course_id]}"
  end

  def unsubscribed
    # Any cleanup needed when channel is unsubscribed
  end

  def speak(data)
    # Broadcast the received message to all subscribers
    ActionCable.server.broadcast("chat_#{params[:course_id]}", { body: data['message'] })
  end
end
