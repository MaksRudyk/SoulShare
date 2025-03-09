class AddEventToEventSongs < ActiveRecord::Migration[7.2]
  def change
    add_reference :event_songs, :event, null: false, foreign_key: true
  end
end
