# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Chewy.strategy(:atomic) do
  current_user = User.create!(email: 'user@example.com', name: "Username", password: '123456', password_confirmation: '123456', role: "admin") if Rails.env.development?

  puts "Populate Users".green
  users = FactoryBot.create_list(:user, 10, :with_avatar)

  puts "Populate Events".green
  events = FactoryBot.create_list(:event, 10, user: current_user)

  puts "Populate Songs".green
  songs = FactoryBot.create_list(:song, 10, user: current_user)

  puts "Populate Participant, EventSongs and Comments".green
  10.times do |i|
    current_user_participant = FactoryBot.create(:event_participant, :organizer, user: current_user, event: events[i])

    10.times do |j|
      event_participant = FactoryBot.create(:event_participant, user: users[j], event: events[i])
      FactoryBot.create(:event_song, event_participant: current_user_participant, event: events[i], song: songs[j], order: j+1)
      FactoryBot.create(:comment, event: events[i], event_participant: event_participant)
    end
  end
end
