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

  enum :status, draft: "draft", open: "open", canceled: "canceled"
  enum :mode, automatic: "automatic", controlled: "controlled"

  scope :ordered, -> { order(starts_at: :desc) }
  scope :upcoming, -> {
    where("starts_at > ? AND status = ?", Time.current, statuses[:open])
  }
  scope :random, -> { order(Arel.sql("RANDOM()")) }
  scope :published, -> { where.not(status: statuses[:draft]) }

  validates :title, presence: true, length: { in: 2..255 }
  validates :status, presence: true, inclusion: { in: statuses.keys }
  validates :mode, presence: true, inclusion: { in: modes.keys }
  validates :starts_at, presence: true
  validates :ends_at, presence: true
  validates :comments_enabled, inclusion: { in: [ true, false ] }

  validate :starts_at_must_be_before_ends_at

  def visible_participants_for(participant)
    return event_participants if participant&.organizer?

    event_participants.reject(&:is_private?)
  end

  def participant?(user)
    event_participants.exists?(user: user, event: self)
  end

  def save_with_organizer
    CreateEventWithOrganizer.new(self).call
  end

  private

  def starts_at_must_be_before_ends_at
    return if starts_at.blank? || ends_at.blank? || starts_at < ends_at

    errors.add(:starts_at, "needs to be earlier than ending of event")
  end
end
