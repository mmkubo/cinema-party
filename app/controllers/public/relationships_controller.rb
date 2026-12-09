class Public::RelationshipsController < Public::ApplicationController

  def create
    user = User.find(params[:user_id])
    Current.user.follow(user)

    redirect_to user_path(user)
  end

  def destroy
    user = User.find(params[:user_id])
    Current.user.unfollow(user)

    redirect_to user_path(user)
  end
  
end