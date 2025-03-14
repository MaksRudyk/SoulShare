FactoryBot.define do
  factory :event_participant do
    event
    user

    trait :without_event do
      event { nil }
    end

    trait :without_user do
      user { nil }
    end

    after(:build) do |event_participant|
      event_participant.update(
        user_name: event_participant.user.name,
        event_name: event_participant.event.title
        ) unless event_participant.user.nil? or event_participant.event.nil?
    end
  end
end
