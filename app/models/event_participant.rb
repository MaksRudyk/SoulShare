class EventParticipant < ApplicationRecord
  belongs_to :event
  belongs_to :user

  has_many :event_songs

  enum :role, organizer: 0, performer: 1, moderator: 2, guest: 3

  validates :role, presence: true, inclusion: { in: roles.keys }
  validates :event, presence: true
  validates :user, presence: true
  validates :role, presence: true
  validates :event, uniqueness: { scope: :user }
end
