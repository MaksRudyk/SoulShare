class Event < ApplicationRecord
  belongs_to :location
  belongs_to :user
  belongs_to :current_song, class_name: "EventSong", optional: true
  belongs_to :current_performer, class_name: "EventParticipant", optional: true

  has_many :event_songs
  has_many :event_participants

  enum :status, [ :planned, :completed, :canceled ]
  enum :mode, [ :automatic, :controlled ]
end
