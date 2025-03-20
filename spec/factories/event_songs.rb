FactoryBot.define do
  factory :event_song do
    order { Faker::Number.between(from: 1, to: 10) }
    event
    event_participant
    song

    trait :without_event do
      event { nil }
    end

    trait :without_song do
      song { nil }
    end

    trait :without_order do
      order { nil }
    end
  end
end
