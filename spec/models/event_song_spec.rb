require 'rails_helper'

RSpec.describe EventSong, type: :model do
  let(:user) { User.new(name: 'Test Name', bio: 'Test Bio') }
  let(:location) { Location.new(name: 'Test Name', address: 'Test Address', city: 'Test City', country: 'Test Country', lat: 1.5, lng: 1.5) }
  let(:event) { Event.new(title: 'Test title', description: 'Test description', starts_at: DateTime.now, ends_at: DateTime.now, user: user, location: location) }
  let(:song) { Song.new(title: 'Test Title', author: 'Test author', genre: 'Test Genre', rating: 3, user: user) }
  let(:event_participant) { EventParticipant.new(event: event, user: user) }

  context 'validations' do
    it 'is valid with valid attributes' do
      event_song = EventSong.new(event: event, song: song, order: 1, event_participant: event_participant, song_name: song.title)
      expect(event_song).to be_valid
    end

    it 'is not valid without an event' do
      event_song = EventSong.new(song: song, order: 1, event_participant: event_participant)
      expect(event_song).to be_invalid
    end

    it 'is not valid without a song' do
      event_song = EventSong.new(event: event, order: 1, event_participant: event_participant)
      expect(event_song).to be_invalid
    end

    it 'is not valid without an order' do
      event_song = EventSong.new(event: event, song: song, event_participant: event_participant)
      expect(event_song).to be_invalid
    end

    it 'is not valid without an event_participant' do
      event_song = EventSong.new(event: event, song: song, order: 1)
      expect(event_song).to be_invalid
    end
  end
end
