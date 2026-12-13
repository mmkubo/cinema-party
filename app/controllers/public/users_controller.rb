class Public::UsersController < Public::ApplicationController
  before_action :set_user, only: [:show, :follows]
  before_action :ensure_own_user, only: [:edit, :update, :withdraw]
  before_action :ensure_guest_user, only: [:edit, :update, :withdraw]

  def mypage
    @user = Current.user
    @shouts = @user.shouts.order(created_at: :desc)
    @notes = @user.notes.order(created_at: :desc)
    @questions = @user.questions.order(created_at: :desc)
    @watch_plans = @user.watch_plans
                      .includes(:movie)
                      .where("watch_date >= ?", Date.current)
                      .order(watch_date: :asc)
    @liked_shouts = @user.liked_shouts
                     .includes(:movie, :user)
                     .order("shout_likes.created_at DESC")
  end

  def show
    @shouts = @user.shouts.order(created_at: :desc).limit(10)
  end

  def edit
    @user = Current.user
  end

  def update
    @user = Current.user

    if @user.update(user_params)
      redirect_to mypage_path, notice: "プロフィールを更新しました。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def withdraw
    Current.user.update(is_active: false)
    terminate_session
    redirect_to new_registration_path
  end

  def follows
    @followings = @user.followings
    @followers = @user.followers
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:name, :email_address, :avatar)
  end

  def ensure_own_user
    redirect_to mypage_path unless params[:id].to_i == Current.user.id
  end

  def ensure_guest_user
    if Current.user&.guest_user?
      redirect_to user_path(Current.user),
                  alert: "ゲストユーザーはプロフィールを編集できません。"
    end
  end
end