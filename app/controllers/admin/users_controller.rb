module Admin
  class UsersController < ApplicationController
    before_action :authenticate_user!
    before_action :require_admin

    def index
      @users = collection
    end

    def impersonate
      user = resource
      impersonate_user(user)

      redirect_to root_path
      return if user == true_user
      flash[:notice] = "You are now impersonating #{user.name}"
    end

    def stop_impersonating
      stop_impersonating_user

      redirect_to root_path, notice: "You are no longer impersonating"
    end

    private

    def collection
      User.order(:id)
    end

    def resource
      collection.find(params[:id])
    end

    def require_admin
      return if true_user.admin?

      redirect_to root_path, alert: "You are not authorized to view this page"
    end
  end
end
