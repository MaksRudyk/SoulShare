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
    EventSongs::ReorderAfterDestroyService.new(self).call

  rescue ActiveRecord::Rollback => e
    self.errors.add(:base, e.message)
  end
end
