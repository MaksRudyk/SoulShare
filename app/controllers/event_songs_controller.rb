class EventSongsController < ApplicationController
  before_action :authenticate_user!

  def new
    @event = Event.find(params[:event_id])
    @event_song = EventSong.new
  end

  def create
    @event = Event.find(params[:event_id])
    @current_user_participant = current_user.event_participants.find_by(event: @event)
    @event_song = EventSong.new(event_song_params)
    @event_song.event_participant = @current_user_participant
    @event_song.event = @event

    if @event_song.save
      redirect_to @event, notice: "Event song was successfully created"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @event = Event.find(params[:event_id])
    @event_song = resource
  end

  def update
    @event = Event.find(params[:event_id])
    @event_song = resource

    if @event_song.update(event_song_params)
      redirect_to @event, notice: "Event song was successfully updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @event = Event.find(params[:event_id])
    @event_song = resource

    @event_song.destroy!
    redirect_to @event, status: :see_other, notice: "Event song was successfully destroyed"
  end

  private

  def resource
    @event_song ||= EventSong.find(params[:id])
  end

  def event_song_params
    params.require(:event_song).permit(:is_performed, :order, :song_id)
  end
end
