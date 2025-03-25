class EventsController < ApplicationController
  before_action :set_event, only: [ :show, :edit, :update, :destroy ]
  before_action :authenticate_user!, except: [ :index, :show ]
  before_action :check_role, only: [ :edit, :update, :destroy ]

  def index
    @events = Event.all
  end

  def new
    @event = Event.new
  end

  def show
    @event_participant = EventParticipant.new
    @event_participants_count = @event.event_participants.count

    if user_signed_in?
      @current_user_participant = current_user.event_participants.find_by(event: @event)
    end

    if @current_user_participant.present? && @current_user_participant.organizer?
      @event_participants = @event.event_participants
    else
      @event_participants = @event.event_participants.reject { |event_participant| event_participant.is_private? }
    end
  end

  def create
    @event = Event.new(event_params)
    @event.user = current_user
    respond_to do |format|
      if @event.save
        EventParticipant.create(user: current_user, role: "organizer", event: @event)
        format.html { redirect_to @event, notice: "Event was successfully created" }
        format.json { render :show, status: :created, location: @event }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @event.errors, status: :unprocessable_entity }
      end
    end
  end

  def edit
  end

  def update
    respond_to do |format|
      if @event.update(event_params)
        format.html { redirect_to @event, notice: "Event was successfully updated" }
        format.json { render :show, status: :ok, location: @event }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @event.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @event.destroy!

    respond_to do |format|
      format.html { redirect_to events_path, status: :see_other, notice: "Event was successfully destroyed" }
      format.json { head :no_content }
    end
  end

  private

  def set_event
    @event = Event.find(params[:id])
  end

  def check_role
    event = Event.find(params[:id])
    current_user_participant = current_user.event_participants.find_by(event: event)
    redirect_to event, notice: "You are not organizer of this event" unless current_user_participant.present? && current_user_participant.organizer?
  end

  def event_params
    params.require(:event).permit(:title, :description, :starts_at, :ends_at, :status)
  end
end
