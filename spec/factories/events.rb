FactoryBot.define do
  factory :event do
    title { "Test title" }
    description { "Test description" }
    starts_at { DateTime.now }
    ends_at { DateTime.now }
    location
    user
  end
end
