require "rails_helper"

RSpec.describe "Admin::Songs", type: :request do
  let(:song) { create(:song) }
  let(:user) { create(:user, :admin) }

  before do
    sign_in user
  end

  describe "GET /index" do
    context "when user is admin" do
      it "returns http success" do
        get admin_songs_path

        expect(response).to be_successful
      end
    end

    context "when user is not admin" do
      before do
        user.update(role: User::USER)
      end

      it "redirects to root path when not admin" do
        get admin_songs_path

        expect(response).to redirect_to(root_path)
        expect(flash[:alert]).to eq "You are not authorized to view this page"
      end
    end
  end
end
