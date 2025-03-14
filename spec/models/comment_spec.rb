require 'rails_helper'

RSpec.describe Comment, type: :model do
  let(:event_participant) { create(:event_participant) }
  let(:event) { build(:event) }

  context 'validations' do
    it 'is valid with valid attributes' do
      expect(build(:comment)).to be_valid
    end

    it 'is not valid without content' do
      expect(build(:comment, content: nil)).to be_invalid
    end

    it 'is not valid without an event' do
      expect(build(:comment, event: nil)).to be_invalid
    end
  end
end
