FactoryBot.define do
  factory :event do
    title { Faker::Lorem.paragraph }
    description { Faker::Lorem.paragraph(sentence_count: 4) }
    starts_at { DateTime.now }
    ends_at { DateTime.now }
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
  end
end
