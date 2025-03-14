FactoryBot.define do
  factory :user do
    # Devise
    name { Faker::Name.name }
    email { Faker::Internet.email }
    password { "password" }
    password_confirmation { "password" }
    bio { "Test bio" }
  end
end
