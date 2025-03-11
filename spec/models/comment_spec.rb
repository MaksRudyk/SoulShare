require 'rails_helper'

RSpec.describe Comment, type: :model do
  let(:user) { User.new(name: 'Test Name', bio: 'Test Bio') }
  let(:location) { Location.new(name: 'Test Name', address: 'Test Address', city: 'Test City', country: 'Test Country', lat: 1.5, lng: 1.5) }
  let(:event) { Event.new(title: 'Test title', description: 'Test description', starts_at: DateTime.now, ends_at: DateTime.now, user: user, location: location) }

  context 'validations' do
    it 'is valid with valid attributes' do
      comment = Comment.new(content: 'Test content', user: user, event: event)
      expect(comment).to be_valid
    end

    it 'is not valid without content' do
      comment = Comment.new(user: user, event: event)
      expect(comment).to be_invalid
    end

    it 'is not valid without a user' do
      comment = Comment.new(content: 'Test content', event: event)
      expect(comment).to be_invalid
    end

    it 'is not valid without an event' do
      comment = Comment.new(content: 'Test content', user: user)
      expect(comment).to be_invalid
    end
  end
end
