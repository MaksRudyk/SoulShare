class Comment < ApplicationRecord
  belongs_to :user
  belongs_to :event

  has_one :comment_moderation, dependent: :destroy

  validates :content, presence: true
end
