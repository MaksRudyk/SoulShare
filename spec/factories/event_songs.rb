FactoryBot.define do
  factory :event_song do
    order { 1 }
    association :event
    association :event_participant

    after(:build) do |event_song|
      event_song.update(song_name: event_song.song.title) unless event_song.song.nil?
    end
  end
end
