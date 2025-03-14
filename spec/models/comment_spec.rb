require 'rails_helper'

RSpec.describe Comment, type: :model do
  context 'validations' do
    it 'is valid with valid attributes' do
      expect(build(:comment)).to be_valid
    end

    it 'is not valid without content' do
      expect(build(:comment, :without_content)).to be_invalid
    end

    it 'is not valid without a user' do
      expect(build(:comment, :without_user)).to be_invalid
    end

    it 'is not valid without an event' do
      expect(build(:comment, :without_event)).to be_invalid
    end
  end
end
