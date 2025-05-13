class AddUniqueIndexToEventSongs < ActiveRecord::Migration[7.2]
  def change
    add_index :event_songs, [ :event_id, :order ], unique: true
  end
end
