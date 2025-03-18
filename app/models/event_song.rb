class EventSong < ApplicationRecord
  belongs_to :event
  belongs_to :song
  belongs_to :event_participant, optional: true

  validates :order, presence: true, numericality: { greater_than_or_equal_to: 0 }
end
