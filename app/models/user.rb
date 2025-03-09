class User < ApplicationRecord
  has_many :ratings
  has_many :favorites
  has_many :songs
  has_many :event_participants
  has_many :events
end
