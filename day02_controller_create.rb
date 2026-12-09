def create
  @chat_room = current_user.chat_rooms.find(params[:chat_room_id])

  @message = @chat_room.messages.build(
    message_params.merge(user: current_user)
  )

  # （保存と画面の更新は3日目）
end

private

  def message_params
    params.require(:message).permit(:body)
  end
