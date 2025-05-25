require 'open-uri'

FactoryBot.define do
  factory :user do
    # Devise
    name { Faker::Name.name }
    email { Faker::Internet.email }
    password { Faker::Internet.password(min_length: 6) }
    bio { "Test bio" }

    trait :with_avatar do
      after(:build) do |user|
        avatar_url = Faker::Avatar.image(size: "300x300", format: "png", set: "set5", bgset: "bg1")

        user.avatar.attach(
          io: URI.open(avatar_url),
          filename: File.basename(avatar_url),
        )
      end
    end

    trait :admin do
      role { User::ADMIN }
    end

    trait :without_name do
      name { nil }
    end

    trait :without_bio do
      bio { nil }
    end

    trait :without_email do
      email { nil }
    end

    trait :without_password do
      password { nil }
    end
  end
end
