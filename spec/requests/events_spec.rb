require 'rails_helper'

RSpec.describe "Events", type: :request do
  let(:event) { create(:event) }
  let(:user) { create(:user) }
  let(:valid_attributes) { attributes_for(:event) }
  let(:invalid_attributes) { attributes_for(:event, :without_title) }
  let(:event_participant) { create(:event_participant, :organizer, event: event, user: user) }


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
    context "when user is not a participant" do
      it "returns http success and excludes private participants" do
        create(:event_participant, :private, event: event)
        create(:event_participant, :not_private, event: event)

        get event_path(event)
        expect(response).to be_successful

        expect(assigns(:event_participants).count).to eq(1)
        expect(assigns(:event_participants).first.is_private).to be_falsey
        expect(assigns(:event_participants_count)).to eq(2)
      end
    end

    context "when user is an organizer" do
      it "returns http success and includes all participants" do
        create(:event_participant, :organizer, event: event, user: user)
        create(:event_participant, :private, event: event)
        create(:event_participant, :not_private, event: event)

        get event_path(event)
        expect(response).to be_successful

        expect(assigns(:event_participants).count).to eq(3)
        expect(assigns(:event_participants_count)).to eq(3)
        expect(assigns(:current_user_participant).role).to eq("organizer")
      end
    end

    context "when user is a non-organizer participant" do
      it "returns http success and excludes private participants" do
        create(:event_participant, :guest, event: event, is_private: false, user: user)
        create(:event_participant, :private, event: event)
        create(:event_participant, :not_private, event: event)

        get event_path(event)
        expect(response).to be_successful

        expect(assigns(:event_participants).count).to eq(2)
        expect(assigns(:event_participants_count)).to eq(3)
        expect(assigns(:current_user_participant).role).to eq("guest")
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
      create(:event_participant, :organizer, event: event, user: user)
      get edit_event_path(event)

      expect(response).to be_successful
    end
  end

  describe "PATCH /update" do
    context "when event is valid" do
      it "updates an event and redirects" do
        create(:event_participant, :organizer, event: event, user: user)
        patch event_path(event), params: { event: valid_attributes }

        expect(response).to redirect_to(event)
        expect(flash[:notice]).to eq "Event was successfully updated"
      end
    end

    context "when event is invalid" do
      it "does not update an event and renders new with unprocessable_entity status" do
        create(:event_participant, :organizer, event: event, user: user)
        patch event_path(event), params: { event: invalid_attributes }

        expect(response).to be_unprocessable
      end
    end
  end

  describe "DELETE /destroy" do
    it "deletes an event and redirects" do
      create(:event_participant, :organizer, event: event, user: user)
      delete event_path(event)

      expect(response).to redirect_to(events_path)
    end
  end
end
