FactoryBot.define do
  factory :favorite do
    song
    user

    trait :without_song do
      song { nil }
    end

    trait :without_user do
      user { nil }
    end
  end
end
