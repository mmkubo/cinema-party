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
  
end