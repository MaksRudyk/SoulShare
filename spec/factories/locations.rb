FactoryBot.define do
  factory :location do
    name { Faker::Locations::Australia.location }
    address { Faker::Address.full_address }
    city { Faker::Address.city }
    country { Faker::Address.country }
    lat { Faker::Address.latitude }
    lng { Faker::Address.longitude }

    trait :without_name do
      name { nil }
    end

    trait :without_address do
      address { nil }
    end

    trait :without_city do
      city { nil }
    end

    trait :without_country do
      country { nil }
    end

    trait :without_lat do
      lat { nil }
    end

    trait :without_lng do
      lng { nil }
    end
  end
end
