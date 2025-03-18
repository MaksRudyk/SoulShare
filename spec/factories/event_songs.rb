FactoryBot.define do
  factory :event_song do
    order { 1 }
    association :event
    association :event_participant

  end
end
