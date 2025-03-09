class Song < ApplicationRecord
  belongs_to :user

  has_many :event_songs
  has_many :favorites
  has_many :ratings
end
