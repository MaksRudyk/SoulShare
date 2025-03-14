require 'rails_helper'

RSpec.describe EventSong, type: :model do
  context 'validations' do
    it 'is valid with valid attributes' do
      expect(build(:event_song)).to be_valid
    end

    it 'is not valid without an event' do
      expect(build(:event_song, :without_event)).to be_invalid
    end

    it 'is not valid without a song' do
      expect(build(:event_song, :without_song)).to be_invalid
    end

    it 'is not valid without an order' do
      expect(build(:event_song, :without_order)).to be_invalid
    end

    it 'is not valid without an event_participant' do
      expect(build(:event_song, :without_event_participant)).to be_invalid
    end
  end
end
