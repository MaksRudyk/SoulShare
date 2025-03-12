require 'rails_helper'

RSpec.describe Favorite, type: :model do
  let(:user) { User.new(name: 'Test Name', bio: 'Test Bio') }
  let(:song) { Song.new(title: 'Test Title', author: 'Test author', genre: 'Test Genre', rating: 3, user: user) }

  context 'validations' do
    it 'is valid with valid attributes' do
      favorite = Favorite.new(song: song, user: user)
      expect(favorite).to be_valid
    end

    it 'is not valid without a song' do
      favorite = Favorite.new(user: user)
      expect(favorite).to be_invalid
    end

    it 'is not valid without a user' do
      favorite = Favorite.new(song: song)
      expect(favorite).to be_invalid
    end

    it 'is not valid with a duplicate song and user' do
      Favorite.create(song: song, user: user)
      favorite = Favorite.new(song: song, user: user)
      expect(favorite).to be_invalid
    end
  end
end
