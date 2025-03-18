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

  end
end
