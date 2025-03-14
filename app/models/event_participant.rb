class EventParticipant < ApplicationRecord
  belongs_to :event, optional: true
  belongs_to :user, optional: true

  has_many :songs, through: :event_songs
  has_many :event_songs, dependent: :nullify
  has_many :comments, dependent: :nullify
  has_many :comment_moderations, dependent: :nullify

  enum :role, organizer: "organizer", performer: "performer", moderator: "moderator", guest: "guest"

  validates :role, presence: true, inclusion: { in: roles.keys }
  validates :event, uniqueness: { scope: :user }
  validates :user_name, presence: true
  validates :event_name, presence: true
  validates :is_private, inclusion: { in: [ true, false ] }
  validates :is_commenting_disabled, inclusion: { in: [ true, false ] }
end
