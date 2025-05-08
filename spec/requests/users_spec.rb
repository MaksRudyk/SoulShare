require 'rails_helper'

RSpec.describe "Users", type: :request do
  let(:user) { create(:user, :admin) }

  before do
    sign_in user
  end

  describe "GET /index" do
    it "returns http success" do
      get admin_users_path

      expect(response).to be_successful
    end
  end

  describe "POST /impersonate" do
    let(:user_to_impersonate) { create(:user) }

    it "returns http success" do
      post impersonate_admin_user_path(user_to_impersonate), params: { id: user_to_impersonate.id }

      expect(response).to redirect_to(root_path)
      expect(flash[:notice]).to eq("You are now impersonating #{user_to_impersonate.name}")
    end
  end

  describe "POST /stop_impersonating" do
    let(:user_to_impersonate) { create(:user) }

    before do
      post impersonate_admin_user_path(user_to_impersonate), params: { id: user_to_impersonate.id }
    end

    it "returns http success" do
      post stop_impersonating_admin_users_path(user_to_impersonate)

      expect(response).to redirect_to(root_path)
      expect(flash[:notice]).to eq("You are no longer impersonating")
    end
  end
end
