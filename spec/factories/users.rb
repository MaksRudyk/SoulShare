FactoryBot.define do
  factory :user do
    # Devise
    name { Faker::Name.name }
    email { Faker::Internet.email }
    password { password_value }
    password_confirmation { password_value }
    bio { "Test bio" }

    transient do
      password_value { Faker::Internet.password(min_length: 6) }
    end

    trait :without_name do
      name { nil }
    end

    trait :without_bio do
      bio { nil }
    end
  end
end
