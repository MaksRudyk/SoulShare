class Admin::SongsController < SongsController
  before_action :require_admin

  private

  def require_admin
    return if true_user.admin?

    redirect_to root_path, alert: "You are not authorized to view this page"
  end
end
