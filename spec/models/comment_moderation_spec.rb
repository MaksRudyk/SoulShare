require 'rails_helper'

RSpec.describe CommentModeration, type: :model do
  let(:user) { create(:user) }
  let(:song) { create(:song, user: user) }
  let(:comment) { create(:comment) }
  let(:event) { create(:event) }
  let(:event_participant) { create(:event_participant) }

  context 'validations' do
    it 'is valid with valid attributes' do
      expect(build(:comment_moderation)).to be_valid
    end

    it 'is not valid without a comment' do
      expect(build(:comment_moderation, comment: nil)).to be_invalid
    end

    it 'is not valid without a moderator' do
      expect(build(:comment_moderation, moderator: nil)).to be_invalid
    end

    it 'is not valid without a reason' do
      expect(build(:comment_moderation, reason: nil)).to be_invalid
    end
  end
end
