require 'rails_helper'

RSpec.describe Location, type: :model do
  context 'validations' do
    it 'is valid with valid attributes' do
      expect(build(:location)).to be_valid
    end

    it 'is not valid without a name' do
      expect(build(:location, :without_name)).to be_invalid
    end

    it 'is not valid without an address' do
      expect(build(:location, :without_address)).to be_invalid
    end

    it 'is not valid without a city' do
      expect(build(:location, :without_city)).to be_invalid
    end

    it 'is not valid without a country' do
      expect(build(:location, :without_country)).to be_invalid
    end

    it 'is not valid without a lat' do
      expect(build(:location, :without_lat)).to be_invalid
    end

    it 'is not valid without a lng' do
      expect(build(:location, :without_lng)).to be_invalid
    end

    it 'is not valid with a non-numeric lat' do
      expect(build(:location, lat: Faker::Lorem.character)).to be_invalid
    end

    it 'is not valid with a non-numeric lng' do
      expect(build(:location, lng: Faker::Lorem.character)).to be_invalid
    end
  end
end
