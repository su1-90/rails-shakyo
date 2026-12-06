# チャットルームとメッセージの管理
resources :chat_rooms, only: %i[index create show] do
  resources :messages, only: %i[create destroy]
end

# 1. 用語：ネスト
# do ... end の中にresources :messagesを書くと、メッセージのURLがルームの下にぶら下がる
# 形になる。例えば、 /chat_rooms/5/messagesで、「５番のルームのメッセージ」という意味。
# 
# 2. メソッド：resourcesとonly：
# %i[create destroy]は[:create, :destory]というシンボルの配列を短く書いたもの。
# 7つのアクションのうち、作成と削除の2つだけを作る。メッセージを一覧で見せたり編集したりする画面
# は無いので、使わない入り口は作っていない。
# 
# 3. アプリの中でのつながり
# メッセージを送信すると POST /chat_rooms/5/messages が送られ、MessagesController の
# createに案内される。URLの５はparams[:chat_room_id]に入り、コントローラーでは
# current_user.chat_rooms.find(params[:chat_room_id])のように使われている。
