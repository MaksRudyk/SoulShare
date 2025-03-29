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
      role { EventParticipant::ORGANIZER }
      is_private { EventParticipant::NOT_PRIVATE }
    end

    trait :guest do
      role { EventParticipant::GUEST }
    end

    trait :private do
      is_private { EventParticipant::PRIVATE }
    end

    trait :not_private do
      is_private { EventParticipant::NOT_PRIVATE }
    end
  end
end
