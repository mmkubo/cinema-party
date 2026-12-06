class Admin::SessionsController < Admin::ApplicationController
  skip_before_action :require_admin, only: [:new, :create]

  def new
  end

  def create
    admin = Admin.authenticate_by(params.permit(:email_address, :password))

    if admin
      session[:admin_id] = admin.id
      redirect_to admin_users_path
    else
      redirect_to admin_new_session_path,
                  alert: "メールアドレスまたはパスワードが正しくありません。"
    end
  end

  def destroy
    session.delete(:admin_id)
    redirect_to admin_new_session_path
  end
end