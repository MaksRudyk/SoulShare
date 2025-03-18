FactoryBot.define do
  factory :comment do
    content { Faker::Lorem.paragraph }
    event
    event_participant

    trait :without_content do
      content { nil }
    end

    trait :without_event do
      event { nil }
    end

  end
end
