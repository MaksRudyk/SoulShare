class EventSongsController < ApplicationController
  before_action :authenticate_user!
  before_action :check_role, only: [ :edit, :update, :destroy ]

  def new
    @event = event_resource
    @event_song = EventSong.new
  end

  def create
    @event = event_resource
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
    @event = event_resource
    @event_song = resource
  end

  def update
    @event = event_resource
    @event_song = resource

    if @event_song.update(event_song_params)
      redirect_to @event, notice: "Event song was successfully updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @event = event_resource
    @event_song = resource

    if @event_song.destroy
      ActiveRecord::Base.transaction do
        collection.where('"order" > ?', @event_song.order).order(:order).each do |song|
          raise ActiveRecord::Rollback if !song.update(order: song.order - 1)
        end
      end

      redirect_to @event, status: :see_other, notice: "Event song was successfully destroyed"
    else
      redirect_to @event, alert: "Oops! Couldn't destroy event song: #{@event_song.errors.full_messages.join(", ")}"
    end

  rescue ActiveRecord::Rollback
    redirect_to @event, alert: "Deleted, but couldn't update order of other songs"
  end

  private

  def collection
    EventSong.where(event: event_resource)
  end

  def resource
    collection.find(params[:id])
  end

  def event_resource
    Event.find(params[:event_id])
  end

  def check_role
    event = event_resource
    current_user_participant = current_user.event_participants.find_by(event: event)

    return if current_user_participant.present? && current_user_participant.role != "guest"

    redirect_to event, notice: "You don't have permission to edit this event song"
  end

  def event_song_params
    params.require(:event_song).permit(:is_performed, :order, :song_id)
  end
end
