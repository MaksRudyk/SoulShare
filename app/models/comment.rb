class Comment < ApplicationRecord
  belongs_to :user
  belongs_to :event

  has_one :comment_moderation

  validates :content, presence: true
  validates :user, presence: true
  validates :event, presence: true
end
