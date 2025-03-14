FactoryBot.define do
  factory :comment do
    content { Faker::Lorem.paragraph }
    event
    user

    trait :without_content do
      content { nil }
    end

    trait :without_user do
      user { nil }
    end

    trait :without_event do
      event { nil }
    end

    after(:build) do |comment|
      comment.update(user_name: comment.user.name) unless comment.user.nil?
    end
  end
end
