FactoryBot.define do
  factory :song do
    title { 'Test Title' }
    author { 'Test Author' }
    genre { 'Test Genre' }
    rating { 3 }
    association :user

  end
end
