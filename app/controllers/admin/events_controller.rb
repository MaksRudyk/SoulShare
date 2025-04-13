class Admin::EventsController < EventsController
  before_action :authenticate_user!
  before_action :require_admin

  def index
    @events = collection
  end

  private

  def collection
    Event.all
  end

  def resource
    collection.find(params[:id])
  end

  def event_params
    params.require(:event).permit(:title, :description, :starts_at, :ends_at, :status)
  end

  def require_admin
    return if true_user.admin?

    redirect_to root_path, alert: "You are not authorized to view this page"
  end
end
