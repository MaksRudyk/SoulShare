require 'rails_helper'

RSpec.describe Event, type: :model do
  context 'validations' do
    it 'is valid with valid attributes' do
      expect(build(:event)).to be_valid
    end

    it 'is not valid without a title' do
      expect(build(:event, :without_title)).to be_invalid
    end

    it 'is not valid without a starts_at' do
      expect(build(:event, :without_starts_at)).to be_invalid
    end

    it 'is not valid without an ends_at' do
      expect(build(:event, :without_ends_at)).to be_invalid
    end

    it 'is not valid without a user' do
      expect(build(:event, :without_user)).to be_invalid
    end

    it 'is not valid with past times' do
      expect(build(:event, :with_past_times)).to be_invalid
    end

    it 'is not valid with ends_at earlier than start_at' do
      expect(build(:event, :ends_at_earlier_starts_at)).to be_invalid
    end
  end
end
