require 'rails_helper'

RSpec.describe "Admin::Events", type: :request do
  let(:event) { create(:event) }
  let(:user) { create(:user, :admin) }
  let(:valid_attributes) { attributes_for(:event) }
  let(:invalid_attributes) { attributes_for(:event, :without_title) }

  before do
    sign_in user
  end

  describe "GET /index" do
    context "when user is admin" do
      it "returns http success" do
        get admin_events_path

        expect(response).to be_successful
      end
    end

    context "when user is not admin" do
      before do
        user.update(role: User::USER)
      end

      it "redirects to root path when not admin" do
        get admin_events_path

        expect(response).to redirect_to(root_path)
        expect(flash[:alert]).to eq "You are not authorized to view this page"
      end
    end
  end

  describe "GET /edit" do
    it "returns http success" do
      get edit_admin_event_path(event)

      expect(response).to be_successful
    end
  end

  describe "PATCH /update" do
    context "when event is valid" do
      it "updates the event and redirects" do
        patch admin_event_path(event), params: { event: valid_attributes }

        expect(response).to redirect_to(admin_events_path)
        expect(flash[:notice]).to eq "Event was successfully updated"
      end
    end

    context "when event is invalid" do
      it "does not update the event and renders edit with unprocessable_entity status" do
        patch admin_event_path(event), params: { event: invalid_attributes }

        expect(response).to be_unprocessable
      end
    end
  end

  describe "DELETE /destroy" do
    it "deletes event and redirects" do
      delete admin_event_path(event)

      expect(response).to redirect_to(admin_events_path)
      expect(flash[:notice]).to eq "Event was successfully destroyed"
    end

    context "when event cannot be destroyed" do
      before do
        allow_any_instance_of(Event).to receive(:destroy).and_return(false)
      end

      it "redirects with alert" do
        delete admin_event_path(event)

        expect(response).to redirect_to(admin_events_path)
        expect(flash[:alert]).to eq "Event could not be destroyed"
      end
    end
  end
end
