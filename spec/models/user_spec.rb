require 'rails_helper'

RSpec.describe User, type: :model do
  context 'validations' do
    it 'is valid with valid attributes' do
      user = User.new(name: 'Test Name', bio: 'Test Bio')
      expect(user).to be_valid
    end

    it 'is valid without a bio' do
      user = User.new(name: 'Test Name')
      expect(user).to be_valid
    end

    it 'is not valid without a name' do
      user = User.new(bio: 'Test Bio')
      expect(user).to be_invalid
    end
  end
end
