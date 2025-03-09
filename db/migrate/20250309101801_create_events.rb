class CreateEvents < ActiveRecord::Migration[7.2]
  def change
    create_table :events do |t|
      t.string :title
      t.text :description
      t.datetime :start_time
      t.datetime :end_time
      t.references :location, null: false, foreign_key: true
      t.integer :status
      t.references :user, null: false, foreign_key: true
      t.references :current_song, null: true, foreign_key: { to_table: :event_songs }
      t.references :current_performer, null: true, foreign_key: { to_table: :event_participants }
      t.integer :mode
      t.boolean :comments_enabled

      t.timestamps
    end
  end
end
