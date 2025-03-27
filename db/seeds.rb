# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
current_user = User.create!(email: 'user@example.com', name: "Username", password: '123456', password_confirmation: '123456') if Rails.env.development?
users = []
10.times do
  users << User.create!(email: Faker::Internet.email, name: Faker::Name.name, password: '123456', password_confirmation: '123456') if Rails.env.development?
end

10.times do
  event = FactoryBot.create(:event, user: current_user)
  FactoryBot.create(:song, user: current_user)

  10.times do |i|
    FactoryBot.create(:event_participant, user: users[i], event: event)
  end

  FactoryBot.create(:event_participant, :organizer, user: current_user, event: event)
end
