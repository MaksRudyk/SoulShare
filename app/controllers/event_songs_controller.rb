class EventSongsController < ApplicationController
  before_action :authenticate_user!

  def new
    @event_song = EventSong.new
    @event = Event.find(params[:event_id])
  end

  def create
    @event = Event.find(params[:event_id])
    @current_user_participant = current_user.event_participants.find_by(event: @event)
    @event_song = EventSong.new(event_song_params)
    @event_song.event_participant = @current_user_participant
    @event_song.event = @event

    respond_to do |format|
      if @event_song.save
        format.html { redirect_to @event, notice: "Event song was successfully created" }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def edit
    @event_song = EventSong.find(params[:id])
  end

  def update
    @event_song = EventSong.find(params[:id])

    respond_to do |format|
      if @event_song.update(event_song_params)
        format.html { redirect_to @event_song, notice: "Event song was successfully updated" }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @event_song = EventSong.find(params[:id])

    @event_song.destroy!
    respond_to do |format|
      format.html { redirect_to event_songs_path, status: :see_other, notice: "EventSong was successfully destroyed" }
    end
  end

  private

  def event_song_params
    params.require(:event_song).permit(:is_performed, :order, :song_id)
  end
end
