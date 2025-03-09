class CreateEventParticipants < ActiveRecord::Migration[7.2]
  def change
    create_table :event_participants do |t|
      # t.references :event, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.integer :role, null: false, default: 3
      t.boolean :is_private, default: false
      t.boolean :is_commenting_disabled, default: false

      t.timestamps
    end
  end
end
