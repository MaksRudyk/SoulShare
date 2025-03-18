class User < ApplicationRecord
  has_many :ratings, dependent: :nullify
  has_many :favorites, dependent: :destroy
  has_many :songs, dependent: :nullify
  has_many :event_participants, dependent: :nullify
  has_many :events, dependent: :restrict_with_error

  validates :name, presence: true, length: { in: 2..100 }
end
