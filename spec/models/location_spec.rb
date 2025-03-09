require 'rails_helper'

RSpec.describe Location, type: :model do
  it 'is valid with valid attributes' do
    location = Location.new(name: 'Test Name', address: 'Test Address', city: 'Test City', country: 'Test Country', lat: 1.0, lng: 1.0)
    expect(location).to be_valid
  end
end
