class EventParticipantsController < ApplicationController
  before_action :set_event_participant, only: [ :edit, :update, :destroy, :show ]
  before_action :set_event, only: [ :create, :destroy, :show, :leave ]
  before_action :set_current_user_participant, only: [ :leave ]
  before_action :authenticate_user!

  def new
    @event_participant = EventParticipant.new
  end

  def show
  end

  def create
    @event_participant = EventParticipant.new(event_participant_params)
    @event_participant.user = current_user
    @event_participant.event = @event

    respond_to do |format|
      if @event_participant.save
        format.html { redirect_to @event, notice: "You successfully joined the event" }
        format.json { render json: @event_participant, status: :created, location: @event_participant }
      else
        format.html { redirect_to @event, alert: "You already joined the event" }
        format.json { render json: @event_participant.errors, status: :unprocessable_entity }
      end
    end
  end

  def edit
    @event = @event_participant.event
  end

  def update
    respond_to do |format|
      if @event_participant.update(event_participant_params)
        format.html { redirect_to event_event_participant_path(@event_participant.event, @event_participant), notice: "Participant was successfully updated." }
        format.json { render :show, status: :ok, location: @event_participant }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @event_participant.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @event_participant.destroy!
    respond_to do |format|
      format.html { redirect_to @event, notice: "You successfully deleted participant." }
      format.json { head :no_content }
    end
  end

  def leave
    if @current_user_participant
      @current_user_participant.destroy!
      respond_to do |format|
        format.html { redirect_to @event, notice: "You successfully left the event." }
        format.json { head :no_content }
      end
    else
      respond_to do |format|
        format.html { redirect_to @event, alert: "You are not a participant of this event." }
        format.json { render json: { error: "Participant not found" }, status: :not_found }
      end
    end
  end

  private

    # Use callbacks to share common setup or constraints between actions.
    def set_event_participant
      @event_participant = EventParticipant.find(params[:id])
    end

    def set_event
      @event = Event.find(params[:event_id])
    end

    def set_current_user_participant
      @current_user_participant = current_user.event_participants.find_by(event: @event)
    end
    # Only allow a list of trusted parameters through.
    def event_participant_params
      params.require(:event_participant).permit(:role, :is_private, :is_commenting_disabled)
    end
end
