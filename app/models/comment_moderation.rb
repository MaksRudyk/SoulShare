class CommentModeration < ApplicationRecord
  belongs_to :comment
  belongs_to :moderator, class_name: "EventParticipant"
  enum :action, remove: 0, block: 1, unblock: 2

  validates :reason, presence: true
  validates :action, presence: true, inclusion: { in: actions.keys }
  validates :comment, presence: true
  validates :moderator, presence: true
end
