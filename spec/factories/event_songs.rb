FactoryBot.define do
  factory :event_song do
    order { 1 }
    event
    event_participant
    song

    trait :without_event do
      event { nil }
    end

    trait :without_song do
      song { nil }
    end

    trait :without_order do
      order { nil }
    end

    trait :without_event_participant do
      event_participant { nil }
    end

    after(:build) do |event_song|
      event_song.update(song_name: event_song.song.title) unless event_song.song.nil?
    end
  end
end
