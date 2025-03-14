require 'rails_helper'

RSpec.describe CommentModeration, type: :model do
  context 'validations' do
    it 'is valid with valid attributes' do
      expect(build(:comment_moderation)).to be_valid
    end

    it 'is not valid without a comment' do
      expect(build(:comment_moderation, :without_comment)).to be_invalid
    end

    it 'is not valid without a moderator' do
      expect(build(:comment_moderation, :without_moderator)).to be_invalid
    end

    it 'is not valid without a reason' do
      expect(build(:comment_moderation, :without_reason)).to be_invalid
    end
  end
end
