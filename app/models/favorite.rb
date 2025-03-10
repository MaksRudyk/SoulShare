class Favorite < ApplicationRecord
  belongs_to :user
  belongs_to :song

  validates :user, presence: true
  validates :song, presence: true
  validates :user_id, uniqueness: { scope: :song_id }
end
