class EventParticipant < ApplicationRecord
  belongs_to :event
  belongs_to :user

  has_many :songs, through: :event_songs
  has_many :event_songs, dependent: :nullify
  has_many :comments, dependent: :nullify
  has_many :comment_moderations, foreign_key: "moderator_id", dependent: :restrict_with_error

  ORGANIZER = "organizer".freeze
  PERFORMER = "performer".freeze
  MODERATOR = "moderator".freeze
  GUEST = "guest".freeze
  PRIVATE = true.freeze
  NOT_PRIVATE = false.freeze

  scope :for_event, ->(event) { where(event: event) }

  enum :role, {
    organizer: ORGANIZER,
    performer: PERFORMER,
    moderator: MODERATOR,
    guest: GUEST
  }

  validates :role, presence: true, inclusion: { in: roles.keys }
  validates :event, uniqueness: { scope: :user, message: "already joined this event" }
end
