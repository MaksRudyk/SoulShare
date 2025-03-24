class EventParticipant < ApplicationRecord
  belongs_to :event
  belongs_to :user

  has_many :songs, through: :event_songs
  has_many :event_songs, dependent: :nullify
  has_many :comments, dependent: :nullify
  has_many :comment_moderations, foreign_key: "moderator_id", dependent: :restrict_with_error

  enum :role, organizer: "organizer", performer: "performer", moderator: "moderator", guest: "guest"

  validates :role, presence: true, inclusion: { in: roles.keys }
  validates :event, uniqueness: { scope: :user, message: "already joined this event" }
end
