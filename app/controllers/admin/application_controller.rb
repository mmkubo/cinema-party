class Admin::ApplicationController < ApplicationController
  layout "admin"

  before_action :require_admin
  
  helper_method :current_admin

  private

  def current_admin
    @current_admin ||= Admin.find_by(id: session[:admin_id])
  end

  def require_admin
    redirect_to admin_new_session_path unless current_admin
  end
end