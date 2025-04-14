class EventsController < ApplicationController
  before_action :authenticate_user!, except: [ :index, :show ]
  before_action :check_role, only: [ :edit, :update, :destroy ]

  def index
    query = params[:query].presence || "*"
    status = params[:status_search].presence
    @events = EventsIndex.query(
      query_string: {
        query: query,
        fields: [ "title^2", "description" ],
        default_operator: "AND",
        fuzziness: "AUTO"
      }
    )

    @events = @events.filter(terms: { status: [ status ] }) if status.present?
    @events = @events.order(starts_at: :desc).objects.compact
  end

  def new
    @event = Event.new
  end

  def show
    @event = Event.find(params[:id])
    @event_participant = EventParticipant.new
    @event_participants_count = @event.event_participants.count
    @event_songs = @event.event_songs.order(:order)
    @current_user_participant = current_user_participant
    @event_participants = @event.visible_participants_for(@current_user_participant)
  end

  def create
    @event = Event.new(event_params)
    @event.user = current_user

    if @event.save
      EventParticipant.create(user: current_user, role: "organizer", event: @event)
      redirect_to @event, notice: "Event was successfully created"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @event = Event.find(params[:id])
  end

  def update
    @event = Event.find(params[:id])

    if @event.update(event_params)
      redirect_to @event, notice: "Event was successfully updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @event = Event.find(params[:id])
    @event.destroy!

    redirect_to events_path, status: :see_other, notice: "Event was successfully destroyed"
  end

  private

  def search_params
    params.permit(:query, :status_search)
  end

  def check_role
    event = Event.find(params[:id])
    current_user_participant = current_user.event_participants.find_by(event: event)
    redirect_to event, notice: "You are not organizer of this event" unless current_user_participant.present? && current_user_participant.organizer?
  end

  def current_user_participant
    return unless user_signed_in?

    @current_user_participant ||= current_user.event_participants.find_by(event: @event)
  end

  def event_params
    params.require(:event).permit(:title, :description, :starts_at, :ends_at, :status)
  end
end
