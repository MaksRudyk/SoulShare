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

  validate :starts_at_must_be_before_ends_at
  validate :times_must_be_in_future

  def starts_at_must_be_before_ends_at
    if starts_at.present? && ends_at.present? && starts_at >= ends_at
      errors.add(:starts_at, "needs to be earlier than ending of event")
    end
  end

  def times_must_be_in_future
    if starts_at.present? && starts_at < Time.current
      errors.add(:starts_at, "must be in the future")
    end

    if ends_at.present? && ends_at < Time.current
      errors.add(:ends_at, "must be in the future")
    end
  end

  def update_status
    now = Time.current
    new_status = if now < starts_at
                   :planned
    elsif now.between?(starts_at, ends_at)
                   :ongoing
    elsif now > ends_at
                   :completed
    end
    update(status: new_status) if status != new_status.to_s
  end
end
