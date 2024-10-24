class ChatChannel < ApplicationCable::Channel
  def subscribed
    stream_from "chat_#{params[:course_id]}"
  end

  def unsubscribed
    # Any cleanup needed when channel is unsubscribed
  end

  def speak(data)
    chat = Chat.find_by(course_id: params[:course_id])

    user = params[:user_type].constantize.find(params[:user_id])

    chat.messages.create!(user: user, body: data['message'])

    # Broadcast the received message to all subscribers
    ActionCable.server.broadcast("chat_#{params[:course_id]}", { body: data['message'], user: params[:user_name], user_type: params[:user_type] })
  end
end
