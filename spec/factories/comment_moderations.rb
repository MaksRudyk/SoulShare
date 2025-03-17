FactoryBot.define do
  factory :comment_moderation do
    comment
    moderator { create(:event_participant) }
    reason { Faker::Lorem.sentence }

    trait :without_comment do
      comment { nil }
    end

    trait :without_moderator do
      moderator { nil }
    end

    trait :without_reason do
      reason { nil }
    end

    after(:build) do |comment_moderation|
      comment_moderation.update(
        comment_user_name: comment_moderation.comment.event_participant.user.name,
        comment_text: comment_moderation.comment.content
        ) unless comment_moderation.comment.nil? or comment_moderation.comment.event_participant.nil?
    end
  end
end
