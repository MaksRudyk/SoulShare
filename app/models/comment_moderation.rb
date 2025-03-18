class CommentModeration < ApplicationRecord
  belongs_to :comment
  belongs_to :moderator, class_name: "EventParticipant"
  enum :action, remove: "remove", block: "block", unblock: "unblock"

  validates :reason, presence: true
  validates :action, presence: true, inclusion: { in: actions.keys }
end
