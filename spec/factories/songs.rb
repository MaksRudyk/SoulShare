FactoryBot.define do
  factory :song do
    title { Faker::Music.album }
    author { Faker::Music.band }
    genre { Faker::Music.genre }
    lyrics { Faker::Lorem.paragraphs(number: 3).join("\n\n") }
    rating { Faker::Number.between(from: 1.0, to: 5.0) }
    user

    trait :without_title do
      title { nil }
    end

    trait :without_author do
      author { nil }
    end

    trait :without_genre do
      genre { nil }
    end
  end
end
