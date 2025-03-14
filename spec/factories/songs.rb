FactoryBot.define do
  factory :song do
    title { Faker::Music.album }
    author { Faker::Music.band }
    genre { Faker::Music.genre }
    rating { 3 }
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

    after(:build) do |song|
      song.update(user_name: song.user.name)
    end
  end
end
