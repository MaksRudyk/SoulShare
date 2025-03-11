class CreateEvents < ActiveRecord::Migration[7.2]
  def change
    create_enum :event_status, [ "planned", "ongoing", "completed", "canceled" ]
    create_enum :event_mode, [ "automatic", "controlled" ]

    create_table :events do |t|
      t.string :title, null: false
      t.text :description
      t.datetime :starts_at, null: false
      t.datetime :ends_at, null: false
      t.references :location, null: false, foreign_key: true
      t.enum :status, enum_type: "event_status", default: "planned", null: false
      t.references :user, null: false, foreign_key: true
      t.references :current_song, null: true, foreign_key: { to_table: :event_songs }
      t.references :current_performer, null: true, foreign_key: { to_table: :event_participants }
      t.enum :mode, enum_type: "event_mode", default: "automatic", null: false
      t.boolean :comments_enabled, default: true

      t.timestamps
    end
  end
end
