require 'rails_helper'

RSpec.describe Rating, type: :model do
  let(:user) { User.new(name: 'Test Name', bio: 'Test Bio') }
  let(:song) { Song.new(title: 'Test Title', artist: 'Test Artist', genre: 'Test Genre', rating: 3, user: user) }

  context 'validations' do
    it 'is valid with valid attributes' do
      rating = Rating.new(rating: 3, song: song, user: user)
      expect(rating).to be_valid
    end

    it 'is not valid without a rating' do
      rating = Rating.new(song: song, user: user)
      expect(rating).to be_invalid
    end

    it 'is not valid without a song' do
      rating = Rating.new(rating: 3, user: user)
      expect(rating).to be_invalid
    end

    it 'is not valid without a user' do
      rating = Rating.new(rating: 3, song: song)
      expect(rating).to be_invalid
    end

    it 'is not valid with a duplicate song and user' do
      Rating.create(rating: 3, song: song, user: user)
      rating = Rating.new(rating: 3, song: song, user: user)
      expect(rating).to be_invalid
    end
  end
end
