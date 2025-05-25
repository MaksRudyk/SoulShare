require 'rails_helper'

RSpec.describe User, type: :model do
  let(:user) { create(:user) }

  context 'validations' do
    it 'is valid with valid attributes' do
      expect(build(:user)).to be_valid
    end

    it 'is valid without a bio' do
      expect(build(:user, :without_bio)).to be_valid
    end

    it 'is not valid without a name' do
      expect(build(:user, :without_name)).to be_invalid
    end

    it 'is not valid without an email' do
      expect(build(:user, :without_email)).to be_invalid
    end

    it 'is not valid without an password' do
      expect(build(:user, :without_password)).to be_invalid
    end
  end

  context "when avatar is attached" do
    it "returns processed variant of avatar" do
      expect(user.user_avatar).to be_an_instance_of(ActiveStorage::VariantWithRecord)
    end
  end

  context "when avatar is not attached" do
    before do
      user.avatar = nil
    end

    it "returns default avatar path" do
      expect(user.user_avatar).to eq("/default_avatar.jpg")
    end
  end

  context "#grouped_collection_by_role" do
    let!(:admin_user) { create(:user, :admin) }
    let!(:regular_users) { create_list(:user, 2) }

    it "returns users grouped by role" do
      expect(User.grouped_collection_by_role).to eq([
        [ User::ADMIN, [ admin_user ] ],
        [ User::USER, regular_users ]
    ])
    end
  end
end
