class EventParticipant < ApplicationRecord
  belongs_to :event
  belongs_to :user

  has_many :event_songs

  enum :role, [ :organizer, :performer, :moderator, :uest ]
end
