require 'rails_helper'

RSpec.describe CommentModeration, type: :model do
  let(:user) { User.new(name: 'Test Name', bio: 'Test Bio') }
  let(:comment) { Comment.new(content: 'Test content', user: user) }
  let(:location) { Location.new(name: 'Test Name', address: 'Test Address', city: 'Test City', country: 'Test Country', lat: 1.5, lng: 1.5) }
  let(:event) { Event.new(title: 'Test title', description: 'Test description', starts_at: DateTime.now, ends_at: DateTime.now, user: user, location: location) }
  let(:event_participant) { EventParticipant.new(event: event, user: user, role: :moderator) }

  context 'validations' do
    it 'is valid with valid attributes' do
      comment_moderation = CommentModeration.new(comment: comment, moderator: event_participant, reason: 'Test reason')
      expect(comment_moderation).to be_valid
    end

    it 'is not valid without a comment' do
      comment_moderation = CommentModeration.new(moderator: event_participant, reason: 'Test reason')
      expect(comment_moderation).to be_invalid
    end

    it 'is not valid without a moderator' do
      comment_moderation = CommentModeration.new(comment: comment, reason: 'Test reason')
      expect(comment_moderation).to be_invalid
    end

    it 'is not valid without a reason' do
      comment_moderation = CommentModeration.new(comment: comment, moderator: event_participant)
      expect(comment_moderation).to be_invalid
    end
  end
end
