class EventParticipantsController < ApplicationController
  before_action :set_event_participant, only: [ :edit, :update, :destroy ]
  before_action :set_event, only: [ :create, :destroy, :leave, :update ]
  before_action :set_current_user_participant, only: [ :leave, :update ]
  before_action :check_role, only: [ :edit, :update ]
  before_action :authenticate_user!

  def show
  end

  def create
    @event_participant = EventParticipant.new(event_participant_params)
    @event_participant.user = current_user
    respond_to do |format|
      if @event_participant.save
        format.html { redirect_to @event, notice: "You successfully joined the event" }
        format.json { render json: @event_participant, status: :created, location: @event_participant }
      else
        format.html { redirect_to @event, alert: "Error when joining event" }
        format.json { render json: @event_participant.errors, status: :unprocessable_entity }
      end
    end
  end

  def edit
    @event = @event_participant.event
  end

  def update
    permitted_params = event_participant_params
    permitted_params[:role] = params[:event_participant][:role] if @current_user_participant.organizer?

    respond_to do |format|
      if @current_user_participant != @event_participant
        if @event_participant.update(permitted_params)
          format.html { redirect_to event_path(@event_participant.event), notice: "Participant was successfully updated" }
          format.json { render :show, status: :ok, location: @event_participant }
        else
          format.html { render :edit, status: :unprocessable_entity }
          format.json { render json: @event_participant.errors, status: :unprocessable_entity }
        end
      else
        flash[:alert] = "You can't edit your role"
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @event_participant.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @event_participant.destroy!
    respond_to do |format|
      format.html { redirect_to @event, notice: "You successfully deleted participant" }
      format.json { head :no_content }
    end
  end

  def leave
    if @current_user_participant && !(@current_user_participant.organizer?)
      @current_user_participant.destroy!
      respond_to do |format|
        format.html { redirect_to @event, notice: "You successfully left the event" }
        format.json { head :no_content }
      end
    else
      respond_to do |format|
        format.html { redirect_to @event, alert: "You can't leave the event" }
        format.json { render json: { error: "Participant not found" }, status: :not_found }
      end
    end
  end

  private

  def set_event_participant
    @event_participant = EventParticipant.find(params[:id])
  end

  def set_event
    @event = Event.find(params[:event_id])
  end

  def set_current_user_participant
    @current_user_participant = current_user.event_participants.find_by(event: @event)
  end

  def check_role
    event = Event.find(params[:event_id])
    current_user_participant = current_user.event_participants.find_by(event: event)
    event_participant = EventParticipant.find(params[:id])
    redirect_to event, notice: "You are not organizer of this event" unless current_user_participant.organizer? || event_participant.eql?(current_user_participant)
  end

  def event_participant_params
    params.require(:event_participant).permit(:is_private, :is_commenting_disabled, :event_id)
  end
end
