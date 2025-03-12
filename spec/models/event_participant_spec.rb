require 'rails_helper'

RSpec.describe EventParticipant, type: :model do
  let(:user) { User.new(name: 'Test Name', bio: 'Test Bio') }
  let(:location) { Location.new(name: 'Test Name', address: 'Test Address', city: 'Test City', country: 'Test Country', lat: 1.5, lng: 1.5) }
  let(:event) { Event.new(title: 'Test title', description: 'Test description', starts_at: DateTime.now, ends_at: DateTime.now, user: user, location: location) }

  context 'validations' do
    it 'is valid with valid attributes' do
      event_participant = EventParticipant.new(event: event, user: user, user_name: user.name)
      expect(event_participant).to be_valid
    end

    it 'is not valid without an event' do
      event_participant = EventParticipant.new(user: user)
      expect(event_participant).to be_invalid
    end

    it 'is not valid without a user' do
      event_participant = EventParticipant.new(event: event)
      expect(event_participant).to be_invalid
    end

    it 'is not valid with a duplicate user' do
      EventParticipant.create(event: event, user: user)
      event_participant = EventParticipant.new(event: event, user: user)
      expect(event_participant).to be_invalid
    end
  end
end
