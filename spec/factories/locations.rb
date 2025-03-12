FactoryBot.define do
  factory :location do
    name { "Test Name" }
    address { "Test Address" }
    city { "Test City" }
    country { "Test Country" }
    lat { 1.0 }
    lng { 1.0 }
  end
end
