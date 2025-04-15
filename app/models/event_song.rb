class EventSong < ApplicationRecord
  belongs_to :event
  belongs_to :song
  belongs_to :event_participant, optional: true

  validates :order, presence: true, numericality: { greater_than: 0 }
  validates :order, uniqueness: { scope: :event_id }

  scope :ordered, -> { order(:order) }

  after_destroy :reorder_other_songs

  private

  def reorder_other_songs
    return if ReorderEventSongs.new(self).call

    self.errors.add(:base, "Deleted, but couldn't update order of other songs")
  end
end
