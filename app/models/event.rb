class Event < ApplicationRecord
  belongs_to :location, optional: true
  belongs_to :user
  belongs_to :current_song, class_name: "EventSong", optional: true
  belongs_to :current_performer, class_name: "EventParticipant", optional: true

  has_many :event_songs, dependent: :destroy
  has_many :songs, through: :event_songs
  has_many :event_participants, dependent: :nullify
  has_many :users, through: :event_participants
  has_many :comments, dependent: :destroy

  enum :status, planned: "planned", ongoing: "ongoing", completed: "completed", canceled: "canceled"
  enum :mode, automatic: "automatic", controlled: "controlled"

  validates :title, presence: true, length: { in: 2..255 }
  validates :status, presence: true, inclusion: { in: statuses.keys }
  validates :mode, presence: true, inclusion: { in: modes.keys }
  validates :starts_at, presence: true
  validates :ends_at, presence: true
  validates :comments_enabled, inclusion: { in: [ true, false ] }
end
