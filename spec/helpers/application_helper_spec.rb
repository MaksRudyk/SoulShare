require 'rails_helper'

describe ApplicationHelper, type: :helper do
  describe "#is_current_or_true_user_admin?" do
    let(:current_user) { create(:user, :admin) }
    let(:true_user) { create(:user) }

    before do
      sign_in current_user
    end

    context "when true_user is admin" do
      it "returns true if current user is admin" do
        expect(helper.is_current_or_true_user_admin?).to be true
      end

      it "returns true if current user is not admin and different from true user" do
        expect(helper.is_current_or_true_user_admin?).to be true
      end
    end

    context "when true_user is not admin" do
      before do
        current_user.update(role: User::USER)
      end

      it "returns false if current user is not admin and is the same as true user" do
        expect(helper.is_current_or_true_user_admin?).to be false
      end
    end
  end

  describe "#notification_color" do
    it "returns correct color for notice" do
      expect(helper.notification_color("notice")).to eq("border-green-700 text-green-700")
    end

    it "returns correct color for alert" do
      expect(helper.notification_color("alert")).to eq("border-red-700 text-red-700")
    end

    it "returns correct color for error" do
      expect(helper.notification_color("error")).to eq("border-red-800 text-red-800")
    end

    it "returns default color for unknown type" do
      expect(helper.notification_color("unknown")).to eq("border-gray-700 text-gray-700")
    end
  end

  describe "#notification_icon_color" do
    it "returns correct icon color for notice" do
      expect(helper.notification_icon_color("notice")).to eq("hover:bg-green-700 hover:text-background")
    end

    it "returns correct icon color for alert" do
      expect(helper.notification_icon_color("alert")).to eq("hover:bg-red-700 hover:text-background")
    end

    it "returns correct icon color for error" do
      expect(helper.notification_icon_color("error")).to eq("hover:bg-red-800 hover:text-background")
    end

    it "returns default icon color for unknown type" do
      expect(helper.notification_icon_color("unknown")).to eq("hover:bg-gray-700 hover:text-background")
    end
  end
end
