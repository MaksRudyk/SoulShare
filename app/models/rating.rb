class Rating < ApplicationRecord
  extend ActiveModel::Naming

  belongs_to :user, optional: true
  belongs_to :song

  MAX_SCORE = 5

  validates :score, presence: true, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: MAX_SCORE }
  validates :user_id, uniqueness: { scope: :song_id }

  after_save :calculate_song_rating

  def calculate_song_rating
    return if UpgradeSongRating.call(song)

    errors.add(:base, "Song rating not updated")
  end
end
