FactoryBot.define do
  factory :comment do
    content { "Test content" }
    event
    event_participant

    after(:build) do |comment|
      comment.update(user_name: comment.event_participant.user.name) unless comment.event_participant.nil?
    end
  end
end
