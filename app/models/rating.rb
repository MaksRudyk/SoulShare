class Rating < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :song

  MAX_RATING = 5

  validates :rating, presence: true, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: MAX_RATING }
  validates :user_id, uniqueness: { scope: :song_id }
end
