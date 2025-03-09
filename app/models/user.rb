class User < ApplicationRecord
  has_many :ratings, dependent: :destroy
  has_many :favorites, dependent: :destroy
  has_many :songs
  has_many :event_participants, dependent: :destroy
  has_many :events

  validates :name, presence: true, length: { in: 2..100 }
end
