require 'rails_helper'

RSpec.describe Song, type: :model do
  let(:user) { create(:user) }

  context 'validations' do
    it 'is valid with valid attributes' do
      expect(build(:song, user: user)).to be_valid
    end

    it 'is not valid without a title' do
      expect(build(:song, title: nil, user: user)).to be_invalid
    end

    it 'is not valid without an author' do
      expect(build(:song, author: nil, user: user)).to be_invalid
    end

    it 'is not valid without a genre' do
      expect(build(:song, genre: nil, user: user)).to be_invalid
    end

    it 'rating needs to be between 0 and 5' do
      expect(sbuild(:song, rating: 6, user: user)ong).to be_invalid
    end
  end
end
