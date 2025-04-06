class Rating < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :song

  MAX_SCORE = 5

  validates :score, presence: true, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: MAX_SCORE }
  validates :user_id, uniqueness: { scope: :song_id }
end
