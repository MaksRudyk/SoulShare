require 'rails_helper'

RSpec.describe "Events", type: :request do
  let!(:event) { create(:event) }
  let!(:other_event) { create(:event, status: event.status) }
  let(:user) { create(:user) }
  let(:valid_attributes) { attributes_for(:event) }
  let(:invalid_attributes) { attributes_for(:event, :without_title) }
  let!(:event_participant) { create(:event_participant, :organizer, event: event, user: user) }

  before do
    sign_in user
  end

  describe "GET /index" do
    before do
      EventsIndex.reset!
    end

    it "returns http success when searching first event" do
      get events_path, params: { query: event.title }

      expect(response).to be_successful
      expect(response.body).to include(event.title)
      expect(response.body).not_to include(other_event.title)
    end

    it "returns http success when searching second event" do
      get events_path, params: { query: other_event.title }

      expect(response).to be_successful
      expect(response.body).to include(other_event.title)
      expect(response.body).not_to include(event.title)
    end

    it "returns http success when searching all events" do
      get events_path

      expect(response).to be_successful
      expect(response.body).to include(event.title)
      expect(response.body).to include(other_event.title)
    end

    it "returns http success when searching by status" do
      get events_path, params: { status_search: event.status }

      expect(response).to be_successful
      expect(response.body).to include(event.title)
      expect(response.body).to include(other_event.title)
    end
  end

  describe "GET /new" do
    it "returns http success" do
      get new_event_path

      expect(response).to be_successful
    end
  end

  describe "GET /show" do
    context "when user is not a participant" do
      it "returns http success and excludes private participants" do
        create(:event_participant, :private, event: event)
        create(:event_participant, :not_private, event: event)

        get event_path(event)

        expect(response).to be_successful
        expect(event.visible_participants_for(nil).count).to eq(2)
        expect(event.event_participants.count).to eq(3)
      end
    end

    context "when user is an organizer" do
      it "returns http success and includes all participants" do
        create(:event_participant, :private, event: event)
        create(:event_participant, :not_private, event: event)

        get event_path(event)

        expect(response).to be_successful
        expect(event.visible_participants_for(event_participant).count).to eq(3)
      end
    end

    context "when user is a non-organizer participant" do
      it "returns http success and excludes private participants" do
        create(:event_participant, :private, event: event)
        create(:event_participant, :not_private, event: event)
        event_participant.update(role: "guest")

        get event_path(event)

        expect(response).to be_successful
        expect(event.visible_participants_for(event_participant).count).to eq(2)
        expect(event.event_participants.count).to eq(3)
      end
    end
  end

  describe "POST /create" do
    context "when event is valid" do
      it "creates an event and redirects" do
        post events_path, params: { event: valid_attributes }

        expect(response).to be_redirect
      end
    end

    context "when event is invalid" do
      it "does not create an event and renders new with unprocessable_entity status" do
        post events_path, params: { event: invalid_attributes }

        expect(response).to be_unprocessable
      end
    end
  end

  describe "GET /edit" do
    it "returns http success" do
      get edit_event_path(event)

      expect(response).to be_successful
    end
  end

  describe "PATCH /update" do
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
    it "deletes an event and redirects" do
      delete event_path(event)

      expect(response).to redirect_to(events_path)
    end
  end
end
