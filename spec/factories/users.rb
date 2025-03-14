FactoryBot.define do
  factory :user do
    # Devise
    name { Faker::Name.name }
    bio { Faker::Lorem.paragraph }

    trait :without_name do
      name { nil }
    end

    trait :without_bio do
      bio { nil }
    end
  end
end
