class CreateEvents < ActiveRecord::Migration[7.2]
  def change
    create_table :events do |t|
      t.string :title, null: false
      t.text :description
      t.datetime :start_time, null: false
      t.datetime :end_time, null: false
      t.references :location, null: false, foreign_key: true
      t.integer :status, default: 0
      t.references :user, null: false, foreign_key: true
      t.references :current_song, null: true, foreign_key: { to_table: :event_songs }
      t.references :current_performer, null: true, foreign_key: { to_table: :event_participants }
      t.integer :mode, default: 1
      t.boolean :comments_enabled, default: true

      t.timestamps
    end
  end
end
