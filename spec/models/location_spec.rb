require 'rails_helper'

RSpec.describe Location, type: :model do
  context 'validations' do
    it 'is valid with valid attributes' do
      location = Location.new(name: 'Test Name', address: 'Test Address', city: 'Test City', country: 'Test Country', lat: 1.0, lng: 1.0)
      expect(location).to be_valid
    end

    it 'is not valid without a name' do
      location = Location.new(address: 'Test Address', city: 'Test City', country: 'Test Country', lat: 1.0, lng: 1.0)
      expect(location).to be_invalid
    end

    it 'is not valid without an address' do
      location = Location.new(name: 'Test Name', city: 'Test City', country: 'Test Country', lat: 1.0, lng: 1.0)
      expect(location).to be_invalid
    end

    it 'is not valid without a city' do
      location = Location.new(name: 'Test Name', address: 'Test Address', country: 'Test Country', lat: 1.0, lng: 1.0)
      expect(location).to be_invalid
    end

    it 'is not valid without a country' do
      location = Location.new(name: 'Test Name', address: 'Test Address', city: 'Test City', lat: 1.0, lng: 1.0)
      expect(location).to be_invalid
    end

    it 'is not valid without a lat' do
      location = Location.new(name: 'Test Name', address: 'Test Address', city: 'Test City', country: 'Test Country', lng: 1.0)
      expect(location).to be_invalid
    end

    it 'is not valid without a lng' do
      location = Location.new(name: 'Test Name', address: 'Test Address', city: 'Test City', country: 'Test Country', lat: 1.0)
      expect(location).to be_invalid
    end

    it 'is not valid with a non-numeric lat' do
      location = Location.new(name: 'Test Name', address: 'Test Address', city: 'Test City', country: 'Test Country', lat: 'Test Lat', lng: 1.0)
      expect(location).to be_invalid
    end

    it 'is not valid with a non-numeric lng' do
      location = Location.new(name: 'Test Name', address: 'Test Address', city: 'Test City', country: 'Test Country', lat: 1.0, lng: 'Test Lng')
      expect(location).to be_invalid
    end
  end
end
