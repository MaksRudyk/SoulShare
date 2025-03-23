class EventParticipantsController < ApplicationController
  before_action :set_event_participant, only: [ :edit, :update, :destroy ]
  before_action :set_event, only: [ :create ]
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
  end

  def update
    respond_to do |format|
      if @event_participant.update(event_participant_params)
        format.html { redirect_to @event_participant, notice: "Participant was successfully updated." }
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
      format.html { redirect_to events_path, status: :see_other, notice: "Event was successfully destroyed." }
      format.json { head :no_content }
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

    # Only allow a list of trusted parameters through.
    def event_participant_params
      params.require(:event_participant).permit(:role, :is_private, :is_commenting_disabled)
    end
end
