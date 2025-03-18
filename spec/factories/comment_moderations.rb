FactoryBot.define do
  factory :comment_moderation do
    comment
    moderator { create(:event_participant) }
    reason { "Test reason" }

  end
end
