class Event < ApplicationRecord
  belongs_to :location
  belongs_to :user
  belongs_to :current_song, class_name: "EventSong", optional: true
  belongs_to :current_performer, class_name: "EventParticipant", optional: true

  has_many :event_songs, dependent: :destroy
  has_many :event_participants, dependent: :destroy

  enum :status, planned: 0, completed: 1, canceled: 2
  enum :mode, automatic: 0, controlled: 1

  validates :title, presence: true, length: { in: 2..255 }
  validates :status, presence: true, inclusion: { in: statuses.keys }
  validates :mode, presence: true, inclusion: { in: modes.keys }
  validates :start_time, presence: true
  validates :end_time, presence: true
  validates :location, presence: true
  validates :user, presence: true
end
