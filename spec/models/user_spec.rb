require 'rails_helper'

RSpec.describe User, type: :model do
  context 'validations' do
    it 'is valid with valid attributes' do
      expect(build(:user)).to be_valid
    end

    it 'is valid without a bio' do
      expect(build(:user, :without_bio)).to be_valid
    end

    it 'is not valid without a name' do
      expect(build(:user, :without_name)).to be_invalid
    end
  end
end
