require 'rails_helper'

RSpec.describe Event, type: :model do
  let(:user) { create(:user) }
  let(:song) { create(:song, user: user) }
  let(:location) { create(:location) }

  context 'validations' do
    it 'is valid with valid attributes' do
      expect(build(:event)).to be_valid
    end

    it 'is not valid without a title' do
      expect(build(:event, title: nil)).to be_invalid
    end

    it 'is not valid without a starts_at' do
      expect(build(:event, starts_at: nil)).to be_invalid
    end

    it 'is not valid without an ends_at' do
      expect(build(:event, ends_at: nil)).to be_invalid
    end

    it 'is not valid without a user' do
      expect(build(:event, user: nil)).to be_invalid
    end
  end
end
