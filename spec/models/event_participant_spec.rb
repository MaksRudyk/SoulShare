require 'rails_helper'

RSpec.describe EventParticipant, type: :model do
  context 'validations' do
    it 'is valid with valid attributes' do
      expect(build(:event_participant)).to be_valid
    end

    it 'is not valid without an event' do
      expect(build(:event_participant, :without_event)).to be_invalid
    end

    it 'is not valid without a user' do
      expect(build(:event_participant, :without_user)).to be_invalid
    end
  end

  context 'duplications' do
    let(:user) { create(:user) }
    let(:event) { create(:event) }
    before { create(:event_participant, user: user, event: event, user_name: user.name, event_name: event.title) }

    it 'is not valid with a duplicate user' do
      expect(build(:event_participant, user: user, event: event, user_name: user.name, event_name: event.title)).to be_invalid
    end
  end
end
