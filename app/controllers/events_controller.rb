class EventsController < ApplicationController
  before_action :authenticate_user!, except: [ :index, :show ]
  before_action :check_role, only: [ :edit, :update, :destroy ]

  def index
    @events = EventsSearch.new(search_params, @events).search
  end
  def new
    @event = Event.new
  end

  def show
    @event = resource
    @event_participant = EventParticipant.new
    @event_participants_count = @event.event_participants.count
    @event_songs = @event.event_songs.ordered
    @current_user_participant = current_user_participant
    @event_participants = @event.visible_participants_for(@current_user_participant)
    @comments = @event.comments
  end

  def create
    @event = current_user.events.new(event_params)

    if @event.save_with_organizer
      redirect_to @event, notice: "Event was successfully created"
    else
      flash.now[:alert] = "Errors when creating: #{@event.errors.full_messages.join(', ')}" if @event.errors.include?(:organizer)
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @event = resource
  end

  def update
    @event = resource

    if @event.update(event_params)
      redirect_to @event, notice: "Event was successfully updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @event = resource

    if @event.destroy
      redirect_to events_path, status: :see_other, notice: "Event was successfully destroyed"
    else
      redirect_to @event, alert: "Oops! Event not deleted: #{@event.errors.full_messages.join(', ')}"
    end
  end

  private

  def collection
    Event.all
  end

  def resource
    collection.find(params[:id])
  end

  def search_params
    params.permit(:query, :status_search)
  end

  def check_role
    event = resource
    current_user_participant = current_user.event_participants.find_by(event: event)

    return if current_user_participant.present? && current_user_participant.organizer?

    redirect_to event, notice: "You are not organizer of this event"
  end

  def current_user_participant
    return unless user_signed_in?

    current_user.event_participants.find_by(event: @event)
  end

  def event_params
    params.require(:event).permit(:title, :description, :starts_at, :ends_at, :status)
  end
end
