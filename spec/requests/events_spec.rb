require 'rails_helper'

RSpec.describe "Events", type: :request do
  let(:event) { create(:event) }
  let(:user) { create(:user) }
  let(:valid_attributes) { attributes_for(:event) }
  let(:invalid_attributes) { attributes_for(:event, :without_title) }

  before do
    sign_in user
  end

  describe "GET /index" do
    it "returns http success" do
      get events_path

      expect(response).to be_successful
    end
  end

  describe "GET /new" do
    it "returns http success" do
      get new_event_path

      expect(response).to be_successful
    end
  end

  describe "GET /show" do
    let!(:event_participant_1) { create(:event_participant, :organizer, event: event, user: user) }
    let!(:event_participant_2) { create(:event_participant, :private, event: event) }
    let!(:event_participant_3) { create(:event_participant, :not_private, event: event) }

    context "when user is not a participant" do
      it "returns http success and excludes private participants" do
        get event_path(event)

        expect(response).to be_successful
        expect(event.visible_participants_for(nil).count).to eq(2)
        expect(event.event_participants.count).to eq(3)
      end
    end

    context "when user is an organizer" do
      it "returns http success and includes all participants" do
        get event_path(event)

        expect(response).to be_successful
        expect(event.visible_participants_for(event_participant_1).count).to eq(3)
      end
    end

    context "when user is a non-organizer participant" do
      before do
        event_participant_1.update(role: EventParticipant::GUEST)
      end

      it "returns http success and excludes private participants" do
        get event_path(event)

        expect(response).to be_successful
        expect(event.visible_participants_for(event_participant_1).count).to eq(2)
        expect(event.event_participants.count).to eq(3)
      end
    end
  end

  describe "POST /create" do
    context "when event is valid" do
      it "creates an event and redirects" do
        post events_path, params: { event: valid_attributes }

        expect(response).to be_redirect
        expect(Event.last.event_participants.count).to eq(1)
      end
    end

    context "when event is invalid" do
      it "does not create an event and renders new with unprocessable_entity status" do
        post events_path, params: { event: invalid_attributes }

        expect(response).to be_unprocessable
      end
    end

    context "when event is created but organizer creation fails" do
      before do
        allow_any_instance_of(EventParticipant).to receive(:save).and_return(false)
      end

      it "redirects to the event with an alert" do
        post events_path, params: { event: valid_attributes }

        expect(response).to be_unprocessable
        expect(flash[:alert]).to include "Errors when creating:"
        expect(Event.count).to eq(0)
      end
    end
  end

  describe "GET /edit" do
    let!(:event_participant) { create(:event_participant, :organizer, event: event, user: user) }

    context "when user is an organizer" do
      it "returns http success" do
        get edit_event_path(event)

        expect(response).to be_successful
      end
    end

    context "when user is not an organizer" do
      before do
        event_participant.update(role: EventParticipant::GUEST)
      end

      it "redirects to event when not organizer" do
        get edit_event_path(event)

        expect(response).to redirect_to(event)
        expect(flash[:notice]).to eq "You are not organizer of this event"
      end
    end
  end

  describe "PATCH /update" do
    let!(:event_participant) { create(:event_participant, :organizer, event: event, user: user) }

    context "when event is valid" do
      it "updates an event and redirects" do
        patch event_path(event), params: { event: valid_attributes }

        expect(response).to redirect_to(event)
        expect(flash[:notice]).to eq "Event was successfully updated"
      end
    end

    context "when event is invalid" do
      it "does not update an event and renders new with unprocessable_entity status" do
        patch event_path(event), params: { event: invalid_attributes }

        expect(response).to be_unprocessable
      end
    end
  end

  describe "DELETE /destroy" do
    let!(:event_participant) { create(:event_participant, :organizer, event: event, user: user) }

    context "when user is an organizer" do
      it "deletes an event and redirects" do
        delete event_path(event)

        expect(response).to be_redirect
        expect(flash[:notice]).to eq "Event was successfully destroyed"
      end
    end

    context "when user is not an organizer" do
      before do
        event_participant.update(role: EventParticipant::GUEST)
      end

      it "redirects to event when not organizer" do
        delete event_path(event)

        expect(response).to redirect_to(event)
        expect(flash[:notice]).to eq "You are not organizer of this event"
      end
    end

    context "when event is not destroyed" do
      before do
        allow_any_instance_of(Event).to receive(:destroy).and_return(false)
      end

      it "redirects to event with an alert" do
        delete event_path(event)

        expect(response).to redirect_to(event)
        expect(flash[:alert]).to include "Oops! Event not deleted:"
      end
    end
  end
end
