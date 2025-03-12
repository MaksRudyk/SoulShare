require 'rails_helper'

RSpec.describe Song, type: :model do
  let(:user) { User.new(name: 'Test Name', bio: 'Test Bio') }

  context 'validations' do
    it 'is valid with valid attributes' do
      user = User.new(name: 'Test Name', bio: 'Test Bio')
      song = Song.new(title: 'Test Title', author: 'Test author', genre: 'Test Genre', rating: 3, user: user)
      expect(song).to be_valid
    end

    it 'is not valid without a title' do
      song = Song.new(author: 'Test author', genre: 'Test Genre', rating: 3)
      expect(song).to be_invalid
    end

    it 'is not valid without an author' do
      song = Song.new(title: 'Test Title', genre: 'Test Genre')
      expect(song).to be_invalid
    end

    it 'is not valid without a genre' do
      song = Song.new(title: 'Test Title', author: 'Test author')
      expect(song).to be_invalid
    end

    it 'rating needs to be between 0 and 5' do
      song = Song.new(title: 'Test Title', author: 'Test author', genre: 'Test Genre', rating: 6, user: user)
      expect(song).to be_invalid
    end
  end
end
