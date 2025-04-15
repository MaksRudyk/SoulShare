class ReorderEventSongs
  def initialize(event_song)
    @event_song = event_song
  end

  def call
    songs = affected_songs
    return true if songs.empty?

    ActiveRecord::Base.transaction do
      affected_songs.each do |song|
        if !song.update(order: song.order - 1)
          raise ActiveRecord::Rollback
        end
      end
    end
  end

  private

  def affected_songs
    EventSong
      .where(event_id: @event_song.event_id)
      .where('"order" > ?', @event_song.order)
      .order(:order)
  end
end
