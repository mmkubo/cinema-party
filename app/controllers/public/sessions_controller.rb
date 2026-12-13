class Public::SessionsController < Public::ApplicationController
  allow_unauthenticated_access only: %i[new create guest_login]

  rate_limit to: 10, within: 3.minutes, only: :create, with: -> { redirect_to new_session_url, alert: "Try again later." }

  def new
    if params[:return_to].present? && (return_to = url_from(params[:return_to]))
      session[:return_to_after_authenticating] = return_to
    end
  end

  def create
    if user = User.authenticate_by(params.permit(:email_address, :password))
      # 退会済みユーザーはログインさせない
      if user.is_active
        start_new_session_for user
        redirect_to after_authentication_url
      else
        redirect_to new_session_path, alert: "退会済みのユーザーです。"
      end
    else
      redirect_to new_session_path, alert: "メールアドレスまたはパスワードが正しくありません。"
    end
  end

  def guest_login
    user = User.guest

    start_new_session_for user
    redirect_to user_path(user), notice: "ゲストユーザーとしてログインしました。"
  end

  def destroy
    terminate_session
    redirect_to root_path
  end
end
