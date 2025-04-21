class Admin::EventsController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin

  def index
    @events = collection
  end

  def edit
    @event = resource
  end

  def update
    @event = resource

    if @event.update(event_params)
      redirect_to admin_events_path, notice: "Event was successfully updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @event = resource

    if @event.destroy
      redirect_to admin_events_path, status: :see_other, notice: "Event was successfully destroyed"
    else
      redirect_to admin_events_path, status: :see_other, alert: "Event could not be destroyed"
    end
  end

  private

  def collection
    Event.ordered
  end

  def resource
    collection.find(params[:id])
  end

  def require_admin
    return if true_user.admin?

    redirect_to root_path, alert: "You are not authorized to view this page"
  end

  def event_params
    params.require(:event).permit(:title, :description, :starts_at, :ends_at, :status)
  end
end
