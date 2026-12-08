class Admin::UsersController < Admin::ApplicationController
  before_action :set_user, only: [:show, :withdraw, :reactivate]

  def index
    @users = User.order(created_at: :desc)

    if params[:keyword].present?
      keyword = "%#{params[:keyword]}%"
      @users = @users.where(
        "name LIKE :keyword OR email_address LIKE :keyword",
        keyword: keyword
      )
    end
  end

  def show
  end

  def withdraw
    @user.update(is_active: false)
    redirect_to admin_user_path(@user), notice: "ユーザーを退会状態に変更しました。"
  end

  def reactivate
    @user.update(is_active: true)
    redirect_to admin_user_path(@user), notice: "ユーザーの利用を再開しました。"
  end

  private

  def set_user
    @user = User.find(params[:id])
  end
end