class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin

  def index
    @users = User.order(:id)
  end

  def impersonate
    user = User.find(params[:id])
    impersonate_user(user)

    redirect_to root_path
    return if user == true_user
    flash[:notice] = "You are now impersonating #{user.name}"
  end

  def stop_impersonating
    stop_impersonating_user

    redirect_to root_path
    flash[:notice] = "You are no longer impersonating"
  end

  private

  def require_admin
    redirect_to root_path unless true_user.admin?
  end
end
