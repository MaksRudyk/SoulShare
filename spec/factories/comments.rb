FactoryBot.define do
  factory :comment do
    content { Faker::Lorem.paragraph }
    event
    event_participant

    trait :without_content do
      content { nil }
    end

    trait :without_event do
      event { nil }
    end

    after(:build) do |comment|
      comment.update(user_name: comment.event_participant.user.name) unless comment.event_participant.user.nil?
    end
  end
end
