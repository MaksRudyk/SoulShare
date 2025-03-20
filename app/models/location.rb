class Location < ApplicationRecord
  has_many :events, dependent: :nullify

  validates :name, presence: true, length: { in: 2..255 }
  validates :address, presence: true, length: { in: 2..255 }
  validates :city, presence: true, length: { in: 2..100 }
  validates :country, presence: true, length: { in: 2..100 }
  validates :lat, presence: true, numericality: true
  validates :lng, presence: true, numericality: true
end
