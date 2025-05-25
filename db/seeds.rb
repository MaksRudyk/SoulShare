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
  current_user = User.create!(email: 'user@example.com', name: "Username", password: '123456', password_confirmation: '123456', role: User::ADMIN)

  puts "Populate Users".green
  users = FactoryBot.create_list(:user, 10, :with_avatar)

  puts "Populate Events".green
  events = FactoryBot.create_list(:event, 10, user: current_user)

  puts "Populate Songs".green
  songs = FactoryBot.create_list(:song, 10, user: current_user)

  puts "Populate Participant, EventSongs and Comments".green
  events.each do |event|
    FactoryBot.create(:event_participant, :organizer, user: current_user, event: event)

    users.each do |user|
      participant = FactoryBot.create(:event_participant, user: user, event: event)

      FactoryBot.create(:comment, event: event, event_participant: participant)
    end

    songs.each_with_index do |song, j|
      FactoryBot.create(:event_song, event_participant: event.event_participants.take, event: event, song: song, order: j + 1)
    end
  end
end
