class Comment < ApplicationRecord
  belongs_to :event_participant, optional: true
  belongs_to :event

  has_one :comment_moderation, dependent: :nullify

  validates :content, presence: true
end
