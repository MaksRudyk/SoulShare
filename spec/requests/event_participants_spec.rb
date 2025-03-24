require 'rails_helper'

RSpec.describe "EventParticipants", type: :request do
  let(:event) { create(:event) }
  let(:user) { create(:user) }
  let(:event_participant) { create(:event_participant, event: event, user: user) }

  before do
    sign_in user
  end

  describe "GET /show" do
    it "returns http success" do
      get event_event_participant_path(event, event_participant)
      expect(response).to render_template :show
    end
  end

  describe "POST /create" do
    context "when event is valid" do
      it "creates an event participant and redirects" do
        post event_event_participants_path(event), params: { event_participant: attributes_for(:event_participant, event_id: event.id, user_id: user.id) }
        expect(response).to redirect_to(event)
        expect(EventParticipant.count).to eq(1)
        expect(flash[:notice]).to eq "You successfully joined the event"
      end
      it "throws an error when already joined the event" do
        create(:event_participant, event: event, user: user)
        post event_event_participants_path(event), params: { event_participant: attributes_for(:event_participant, event_id: event.id, user_id: user.id) }
        expect(response).to redirect_to(event)
        expect(EventParticipant.count).to eq(1)
        expect(flash[:alert]).to eq "Error when joining event"

      end
    end
    context "when event is invalid" do
      it "does not create an event and renders new with unprocessable_entity status" do
        post event_event_participants_path(event), params: { event_participant: attributes_for(:event_participant, event_id: event.id, user_id: nil) }
        expect(response).to redirect_to(event)
        expect(EventParticipant.count).to eq(0)
        expect(flash[:alert]).to eq "Error when joining event"

      end
    end
  end

  describe "GET /edit" do
    it "returns http success" do
      get edit_event_event_participant_path(event, event_participant)
      expect(response).to render_template :edit
    end
  end

  describe "PATCH /update" do
    context "when participant is valid" do
      it "updates a participant and redirects" do
        patch event_event_participant_path(event, event_participant), params: { event_participant: attributes_for(:event_participant, event_id: event.id, user_id: user.id) }
        expect(response).to redirect_to(event_event_participant_path(event, event_participant))
        expect(flash[:notice]).to eq "Participant was successfully updated"
      end
    end
    context "when event is invalid" do
      it "does not update the participant and renders edit with unprocessable_entity status" do
        patch event_event_participant_path(event, event_participant), params: { event_participant: attributes_for(:event_participant, :invalid, event_id: event.id, user_id: user.id) }
        expect(response).to be_unprocessable
        expect(response).to render_template(:edit)
      end
    end
  end

  describe "DELETE /destroy" do
    it "deletes a participant and redirects" do
      delete event_event_participant_path(event, event_participant)
      expect(response).to redirect_to(event)
      expect(flash[:notice]).to eq "You successfully deleted participant"
    end
  end

  describe "DELETE /leave" do
    let(:other_event_participant) { create(:event_participant, event: event) }

    it "deletes a participant that is current user and redirects" do
      delete leave_event_event_participant_path(event, event_participant)
      expect(response).to redirect_to(event)
      expect(flash[:notice]).to eq "You successfully left the event"
    end

    it "does not delete the participant and renders edit with unprocessable_entity status" do
      delete leave_event_event_participant_path(event, other_event_participant)
      expect(response).to redirect_to(redirect_to(event))
      expect(flash[:alert]).to eq "You are not a participant of this event"
    end
  end
end
