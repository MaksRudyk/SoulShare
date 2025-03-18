FactoryBot.define do
  factory :event_participant do
    event
    user

    trait :without_event do
      event { nil }
    end

    trait :without_user do
      user { nil }
    end

  end
end
