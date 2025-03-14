FactoryBot.define do
  factory :user do
    # Devise
    name { "Test name" }
    sequence(:email) { |n| "user#{n}@example.com" }
    password { "password" }
    password_confirmation { "password" }
    bio { "Test bio" }
  end
end
