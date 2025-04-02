class EventParticipantsController < ApplicationController
  before_action :check_role, only: [ :edit, :update ]
  before_action :authenticate_user!

  def show
  end

  def create
    @event = event_resource
    @event_participant = current_user.event_participants.new(event_participant_params)

    if @event_participant.save
      redirect_to @event, notice: "You successfully joined the event"
    else
      redirect_to @event, alert: "Error when joining event"
    end
  end

  def edit
    @event_participant = resource
    @event = event_resource
  end

  def update
    @event = event_resource
    @event_participant = resource
    @current_user_participant = current_user.event_participants.find_by(event: @event)

    if @event_participant.update(update_params)
      redirect_to event_path(@event_participant.event), notice: "Participant was successfully updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @event = event_resource
    @event_participant = resource

    @event_participant.destroy!
    redirect_to @event, notice: "You successfully deleted participant"

  rescue ActiveRecord::RecordNotFound
    redirect_to @event, alert: "Can't find this participant"
  rescue ActiveRecord::RecordNotDestroyed
    redirect_to @event, alert: "Oops! Something went wrong"
  end

  def leave
    @event = event_resource
    @current_user_participant = current_user.event_participants.find_by(event: @event)

    if @current_user_participant && !(@current_user_participant.organizer?)
      @current_user_participant.destroy!
      redirect_to @event, notice: "You successfully left the event"
    else
      redirect_to @event, alert: "You can't leave the event"
    end

  rescue ActiveRecord::RecordNotFound
    redirect_to @event, alert: "You already left the event"
  rescue ActiveRecord::RecordNotDestroyed
    redirect_to @event, alert: "Oops! Something went wrong"
  end

  private

  def check_role
    event = event_resource
    current_user_participant = current_user.event_participants.find_by(event: event)
    event_participant = resource

    return if current_user_participant.nil? || current_user_participant.organizer? || event_participant.eql?(current_user_participant)

    redirect_to event, notice: "You are not organizer of this event"
  end

  def update_params
    permitted_params = event_participant_params

    return permitted_params if @current_user_participant.nil? || !@current_user_participant.organizer? || @current_user_participant == @event_participant

    permitted_params[:role] = params[:event_participant][:role]
    permitted_params
  end

  def collection
    EventParticipant.where(event: event_resource)
  end

  def resource
    collection.find(params[:id])
  end

  def event_resource
    Event.find(params[:event_id])
  end

  def event_participant_params
    params.require(:event_participant).permit(:is_private, :is_commenting_disabled, :event_id)
  end
end
