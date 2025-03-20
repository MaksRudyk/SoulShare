require 'rails_helper'

RSpec.describe Favorite, type: :model do
  context 'validations' do
    it 'is valid with valid attributes' do
      expect(build(:favorite)).to be_valid
    end

    it 'is not valid without a song' do
      expect(build(:favorite, :without_song)).to be_invalid
    end

    it 'is not valid without a user' do
      expect(build(:favorite, :without_user)).to be_invalid
    end
  end

  context 'duplications' do
    let(:user) { create(:user) }
    let(:song) { create(:song) }
    before { create(:favorite, song: song, user: user) }

    it 'is not valid with a duplicate song and user' do
      expect(build(:favorite, song: song, user: user)).to be_invalid
    end
  end
end
