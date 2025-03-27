FactoryBot.define do
  factory :event_participant do
    role { EventParticipant.roles.keys.sample }
    is_private { Faker::Boolean.boolean }
    is_commenting_disabled { Faker::Boolean.boolean }
    association :event
    association :user

    trait :without_event do
      event { nil }
    end

    trait :without_user do
      user { nil }
    end

    trait :organizer do
      role { "organizer" }
    end

    trait :invalid do
      role { nil }
    end
  end
end
