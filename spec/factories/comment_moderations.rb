FactoryBot.define do
  factory :comment_moderation do
    comment
    moderator { create(:event_participant) }
    reason { "Test reason" }

    after(:build) do |comment_moderation|
      comment_moderation.update(
        comment_user_name: comment_moderation.comment.user.name,
        comment_text: comment_moderation.comment.content
        ) unless comment_moderation.comment.nil? or comment_moderation.comment.user.nil?
    end
  end
end
