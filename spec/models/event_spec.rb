require 'rails_helper'

RSpec.describe Event, type: :model do
  let(:user) { User.new(name: 'Test Name', bio: 'Test Bio') }
  let(:song) { Song.new(title: 'Test Title', author: 'Test author', genre: 'Test Genre', rating: 3, user: user) }
  let(:location) { Location.new(name: 'Test Name', address: 'Test Address', city: 'Test City', country: 'Test Country', lat: 1.5, lng: 1.5) }
  let(:event_participant) { EventParticipant.new(event: event, user: user) }
  let(:event_song) { EventSong.new(event: event, song: song, order: 1, event_participant: event_participant) }

  context 'validations' do
    it 'is valid with valid attributes' do
      event = Event.new(title: 'Test title', description: 'Test description', starts_at: DateTime.now, ends_at: DateTime.now, user: user, location: location, status: :completed, mode: :automatic)
      expect(event).to be_valid
    end

    it 'is not valid without a title' do
      event = Event.new(description: 'Test description', starts_at: DateTime.now, ends_at: DateTime.now, user: user, location: location)
      expect(event).to be_invalid
    end

    it 'is not valid without a starts_at' do
      event = Event.new(title: 'Test title', description: 'Test description', ends_at: DateTime.now, user: user, location: location)
      expect(event).to be_invalid
    end

    it 'is not valid without an ends_at' do
      event = Event.new(title: 'Test title', description: 'Test description', starts_at: DateTime.now, user: user, location: location)
      expect(event).to be_invalid
    end

    it 'is not valid without a user' do
      event = Event.new(title: 'Test title', description: 'Test description', starts_at: DateTime.now, ends_at: DateTime.now, location: location)
      expect(event).to be_invalid
    end

    it 'is not valid without a location' do
      event = Event.new(title: 'Test title', description: 'Test description', starts_at: DateTime.now, ends_at: DateTime.now, user: user)
      expect(event).to be_invalid
    end
  end
end
