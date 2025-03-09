class CreateEventParticipants < ActiveRecord::Migration[7.2]
  def change
    create_table :event_participants do |t|
      # t.references :event, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.integer :role
      t.boolean :is_private
      t.boolean :is_commenting_disabled

      t.timestamps
    end
  end
end
