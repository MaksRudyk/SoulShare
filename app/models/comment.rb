class Comment < ApplicationRecord
  belongs_to :event_participant, optional: true
  belongs_to :event

  has_one :comment_moderation, dependent: :destroy
  has_one :user, through: :event_participant

  validates :content, presence: true
end
