require 'rails_helper'

RSpec.describe EventParticipant, type: :model do
  let(:user) { create(:user) }
  let(:location) { create(:location) }
  let(:event) { create(:event) }

  context 'validations' do
    it 'is valid with valid attributes' do
      expect(build(:event_participant)).to be_valid
    end

    it 'is not valid without an event' do
      expect(build(:event_participant, event: nil)).to be_invalid
    end

    it 'is not valid without a user' do
      expect(build(:event_participant, user: nil)).to be_invalid
    end

    it 'is not valid with a duplicate user' do
      create(:event_participant, user: user, event: event, user_name: user.name, event_name: event.title)
      expect(build(:event_participant, user: user, event: event, user_name: user.name, event_name: event.title)).to be_invalid
    end
  end
end
