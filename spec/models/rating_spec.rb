require 'rails_helper'

RSpec.describe Rating, type: :model do
  let(:user) { create(:user) }
  let(:song) { create(:song) }

  context 'validations' do
    it 'is valid with valid attributes' do
      expect(build(:rating)).to be_valid
    end

    it 'is not valid without a rating' do
      expect(build(:rating, rating: nil)).to be_invalid
    end

    it 'is not valid without a song' do
      expect(build(:rating, song: nil)).to be_invalid
    end

    it 'is not valid without a user' do
      expect(build(:rating, user: nil)).to be_invalid
    end

    it 'is not valid with a duplicate song and user' do
      create(:rating, song: song, user: user)
      expect(build(:rating, song: song, user: user)).to be_invalid
    end
  end
end
