FactoryBot.define do
  factory :rating do
    rating { Faker::Number.between(from: 0, to: 5) }
    song
    user

    trait :without_song do
      song { nil }
    end

    trait :without_user do
      user { nil }
    end

    trait :without_rating do
      rating { nil }
    end
  end
end
