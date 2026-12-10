class Public::ShoutLikesController < Public::ApplicationController

  def create
    shout = Shout.find(params[:shout_id])
    shout_like = Current.user.shout_likes.new(shout: shout)
    shout_like.save

    redirect_to movie_path(shout.movie)
  end

  def destroy
    shout = Shout.find(params[:shout_id])
    shout_like = Current.user.shout_likes.find_by(shout: shout)
    shout_like&.destroy

    redirect_to movie_path(shout.movie)
  end

  private

  # いいねを操作した画面に戻す
  def redirect_path(shout)
    if params[:from] == "lobby"
      lobby_path(anchor: "lobby-shouts")
    else
      movie_path(shout.movie)
    end
  end
  
end