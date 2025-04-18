require 'rails_helper'

RSpec.describe CommentsHelper, type: :helper do
  describe "#can_modify_comment?" do
    let(:event) { create(:event) }
    let(:comment) { create(:comment, event: event) }
    let(:user) { create(:user) }

    before do
      allow(helper).to receive(:current_user).and_return(user)
    end

    context "when user is an admin" do
      before do
        user.update(role: User::ADMIN)
      end

      it "returns true" do
        expect(helper.can_modify_comment?(event, comment)).to be true
      end
    end

    context "when user is an organizer" do
      let!(:participant) { create(:event_participant, :organizer, event: event, user: user) }

      it "returns true" do
        expect(helper.can_modify_comment?(event, comment)).to be true
      end
    end

    context "when user is the comment's event participant" do
      let!(:participant) { create(:event_participant, :guest, event: event, user: user) }
      let!(:comment) { create(:comment, event: event, event_participant: participant) }

      it "returns true" do
        expect(helper.can_modify_comment?(event, comment)).to be true
      end
    end

    context "when user is not an admin or organizer" do
      let!(:participant) { create(:event_participant, :guest, event: event, user: user) }

      it "returns false" do
        expect(helper.can_modify_comment?(event, comment)).to be false
      end
    end
  end
end
