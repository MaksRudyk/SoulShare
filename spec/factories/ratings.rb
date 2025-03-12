FactoryBot.define do
  factory :rating do
    rating { 3 }
    song
    user
  end
end
