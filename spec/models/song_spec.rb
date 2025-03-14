require 'rails_helper'

RSpec.describe Song, type: :model do
  context 'validations' do
    it 'is valid with valid attributes' do
      expect(build(:song)).to be_valid
    end

    it 'is not valid without a title' do
      expect(build(:song, :without_title)).to be_invalid
    end

    it 'is not valid without an author' do
      expect(build(:song, :without_author)).to be_invalid
    end

    it 'is not valid without a genre' do
      expect(build(:song, :without_genre)).to be_invalid
    end

    it 'rating needs to be between 0 and 5' do
      expect(build(:song, rating: Faker::Number.between(from: 6).to_i)).to be_invalid
    end
  end
end
