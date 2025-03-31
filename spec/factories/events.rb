FactoryBot.define do
  factory :event do
    title { Faker::Lorem.paragraph }
    description { Faker::Lorem.paragraph(sentence_count: 4) }
    starts_at { 1.day.from_now }
    ends_at { 2.day.from_now }
    status { Event.statuses.keys.sample }
    location
    user

    trait :without_title do
      title { nil }
    end

    trait :without_starts_at do
      starts_at { nil }
    end

    trait :without_ends_at do
      ends_at { nil }
    end

    trait :without_user do
      user { nil }
    end

    trait :with_past_times do
      starts_at { 1.day.ago }
      ends_at { 2.day.ago }
    end

    trait :ends_at_earlier_starts_at do
      starts_at { 2.day.from_now }
      ends_at { 1.day.from_now }
    end
  end
end
