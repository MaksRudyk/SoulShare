class CreateEventParticipants < ActiveRecord::Migration[7.2]
  def change
    create_enum :event_participant_role, [ "organizer", "performer", "moderator", "guest" ]

    create_table :event_participants do |t|
      t.references :user, foreign_key: true
      t.enum :role, enum_type: "event_participant_role", default: "guest", null: false
      t.boolean :is_private, null: false, default: false
      t.boolean :is_commenting_disabled, default: false
      t.string :user_name, null: false
      t.string :event_name, null: false

      t.timestamps
    end
  end
end
