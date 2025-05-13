require 'rails_helper'

RSpec.describe "EventParticipants", type: :request do
  let(:event) { create(:event) }
  let(:user) { create(:user) }
  let(:event_participant) { create(:event_participant, :organizer, event: event, user: user) }
  let(:valid_attributes) { attributes_for(:event_participant, event_id: event.id) }
  let(:invalid_attributes) { attributes_for(:event_participant, event_id: nil) }
  let(:event_participant_guest) { create(:event_participant, :guest, event: event, user: user) }
  let(:other_user) { create(:user) }
  let(:other_event_participant) { create(:event_participant, :guest, event: event, user: other_user) }

  before do
    sign_in user
  end

  describe "POST /create" do
    context "when participant is valid" do
      it "creates a participant and redirects" do
        post event_event_participants_path(event), params: { event_participant: valid_attributes }

        expect(response).to redirect_to(event)
        expect(EventParticipant.count).to eq(1)
        expect(flash[:notice]).to eq "You successfully joined the event"
      end

      context "when already joined the event" do
        before do
          create(:event_participant, event: event, user: user)
        end

        it "throws an error" do
          post event_event_participants_path(event), params: { event_participant: valid_attributes }

          expect(response).to redirect_to(event)
          expect(EventParticipant.count).to eq(1)
          expect(flash[:alert]).to eq "Error when joining event"
        end
      end
    end
    context "when event is invalid" do
      it "does not create an participant and renders new with unprocessable_entity status" do
        post event_event_participants_path(event), params: { event_participant: invalid_attributes }

        expect(response).to redirect_to(event)
         expect(EventParticipant.count).to eq(0)
        expect(flash[:alert]).to eq "Error when joining event"
      end
    end
  end

  describe "GET /edit" do
    let(:other_user) { create(:user) }
    let(:other_event_participant) { create(:event_participant, :guest, event: event, user: other_user) }

    it "returns http success" do
      get edit_event_event_participant_path(event, event_participant)

      expect(response).to be_successful
    end

    before do
      event_participant.update(role: EventParticipant::GUEST)
    end

    it "redirects to event when not organizer" do
      get edit_event_event_participant_path(event, other_event_participant)

      expect(response).to redirect_to(event)
      expect(flash[:notice]).to eq "You are not organizer of this event"
    end
  end

  describe "PATCH /update" do
    let!(:event_participant) { create(:event_participant, :organizer, event: event, user: user) }

    context "when participant is valid" do
      it "updates a participant and redirects" do
        patch event_event_participant_path(event, other_event_participant), params: { event_participant: valid_attributes }

        expect(response).to redirect_to(event_path(event))
        expect(flash[:notice]).to eq "Participant was successfully updated"
      end
    end
    context "when event is invalid" do
      it "does not update the participant and renders edit with unprocessable_entity status" do
        patch event_event_participant_path(event, other_event_participant), params: { event_participant: invalid_attributes }

        expect(response).to be_unprocessable
      end
    end
  end

  describe "DELETE /destroy" do
    it "deletes a participant and redirects" do
      delete event_event_participant_path(event, event_participant)

      expect(response).to redirect_to(event)
      expect(flash[:notice]).to eq "You successfully deleted participant"
    end

    describe "when exception RecordNotDestroyed is raised" do
      before do
        allow_any_instance_of(EventParticipant).to receive(:destroy).and_return(false)
      end

      it "redirects with an alert message" do
        delete event_event_participant_path(event, event_participant_guest)

        expect(response).to redirect_to(event)
        expect(flash[:alert]).to eq("Oops! Participant not deleted: #{event_participant_guest.errors.full_messages.join(', ')}")
      end
    end

    describe "when exception RecordNotFound is raised" do
      before do
        allow_any_instance_of(EventParticipant).to receive(:destroy).and_return(false)
      end

      it "redirects with an alert message" do
        delete event_event_participant_path(event, event_participant_guest)

        expect(response).to redirect_to(event)
        expect(flash[:alert]).to eq("Oops! Participant not deleted: #{event_participant_guest.errors.full_messages.join(', ')}")
      end
    end
  end

  describe "DELETE /leave" do
    describe "when deleting as the current user" do
      before do
        sign_out user
        sign_in other_user
      end

      it "deletes a participant that is current user and redirects" do
        delete leave_event_event_participant_path(event, other_event_participant)

        expect(response).to redirect_to(event)
        expect(flash[:notice]).to eq "You successfully left the event"
      end
    end

    describe "when attempting to delete as a non-owner" do
      before do
        sign_in user
      end

      it "does not delete the participant and redirects with an alert" do
        delete leave_event_event_participant_path(event, event_participant)

        expect(response).to redirect_to(event)
        expect(flash[:alert]).to eq "You can't leave the event"
      end
    end

    describe "when exception RecordNotDestroyed is raised" do
      before do
        allow_any_instance_of(EventParticipant).to receive(:destroy).and_raise(ActiveRecord::RecordNotDestroyed)
      end

      it "redirects with an alert message" do
        delete leave_event_event_participant_path(event, event_participant_guest)

        expect(response).to redirect_to(event)
        expect(flash[:alert]).to eq("Oops! Could not leave the event: #{event_participant_guest.errors.full_messages.join(', ')}")
      end
    end

    describe "when exception RecordNotFound is raised" do
      before do
        allow_any_instance_of(EventParticipant).to receive(:destroy).and_raise(ActiveRecord::RecordNotFound)
      end

      it "redirects with an alert message" do
        delete leave_event_event_participant_path(event, event_participant_guest)

        expect(response).to redirect_to(event)
        expect(flash[:alert]).to eq("You already left the event")
      end
    end
  end
end
