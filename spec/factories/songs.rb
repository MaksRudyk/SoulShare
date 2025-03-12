FactoryBot.define do
  factory :song do
    title { 'Test Title' }
    author { 'Test Author' }
    genre { 'Test Genre' }
    rating { 3 }
    association :user

    after(:build) do |song|
      song.update(user_name: song.user.name)
    end
  end
end
