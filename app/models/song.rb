class Song < ApplicationRecord
  belongs_to :user

  has_many :event_songs, dependent: :nullify
  has_many :favorites, dependent: :destroy
  has_many :ratings, dependent: :destroy

  validates :title, presence: true, length: { in: 2..255 }
  validates :author, presence: true, length: { in: 2..255 }
  validates :genre, presence: true, length: { in: 2..50 }
  validates :rating, presence: true, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 5 }
  validates :user_name, presence: true
end
