class Song < ApplicationRecord
  before_save :set_rating

  belongs_to :user, optional: true

  has_many :event_songs, dependent: :restrict_with_error
  has_many :favorites, dependent: :destroy
  has_many :ratings, dependent: :destroy

  validates :title, presence: true, length: { in: 1..255 }
  validates :author, presence: true, length: { in: 2..255 }
  validates :genre, presence: true, length: { in: 2..50 }
  validates :rating, presence: true, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 5 }

  scope :ordered, -> { order(rating: :desc) }

  def set_rating
    return if rating.nil?

    self.rating = rating.round(1)
  end
end
