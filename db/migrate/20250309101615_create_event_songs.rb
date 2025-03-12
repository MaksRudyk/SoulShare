class CreateEventSongs < ActiveRecord::Migration[7.2]
  def change
    create_table :event_songs do |t|
      t.references :song, foreign_key: true
      t.references :event_participant, foreign_key: true
      t.boolean :is_performed, default: false
      t.integer :order, null: false
      t.string :song_name, null: false
      t.string :event_participant_name, null: false

      t.timestamps
    end
  end
end
