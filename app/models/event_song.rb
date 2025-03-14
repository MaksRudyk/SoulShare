class EventSong < ApplicationRecord
  belongs_to :event
  belongs_to :song
  belongs_to :event_participant

  validates :order, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :song_name, presence: true
  validates :is_performed, inclusion: { in: [ true, false ] }
end
