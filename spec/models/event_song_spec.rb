require 'rails_helper'

RSpec.describe EventSong, type: :model do
  let(:user) { create(:user) }
  let(:song) { create(:song, user: user) }
  let(:location) { create(:location) }
  let(:event) { create(:event) }
  let(:event_participant) { create(:event_participant) }

  context 'validations' do
    it 'is valid with valid attributes' do
      expect(build(:event_song, event_participant: event_participant, song: song)).to be_valid
    end

    it 'is not valid without an event' do
      expect(build(:event_song, event_participant: event_participant, song: song, event: nil)).to be_invalid
    end

    it 'is not valid without a song' do
      expect(build(:event_song, event_participant: event_participant)).to be_invalid
    end

    it 'is not valid without an order' do
      expect(build(:event_song, event_participant: event_participant, song: song, order: nil)).to be_invalid
    end

    it 'is not valid without an event_participant' do
      expect(build(:event_song, song: song, event_participant: nil)).to be_invalid
    end
  end
end
