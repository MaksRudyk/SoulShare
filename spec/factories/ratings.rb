FactoryBot.define do
  factory :rating do
    score { Faker::Number.between(from: 0, to: 5) }
    song
    user

    trait :without_song do
      song { nil }
    end

    trait :without_score do
      score { nil }
    end
  end
end
