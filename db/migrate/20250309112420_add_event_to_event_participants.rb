class AddEventToEventParticipants < ActiveRecord::Migration[7.2]
  def change
    add_reference :event_participants, :event, foreign_key: true
    add_index :event_participants, [ :user_id, :event_id ], unique: true
  end
end
