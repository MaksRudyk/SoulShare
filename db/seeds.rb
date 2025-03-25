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
  event = Event.create!(
    title: Faker::Lorem.paragraph,
    description: Faker::Lorem.paragraph(sentence_count: 4),
    starts_at: 1.day.from_now,
    ends_at: 2.day.from_now,
    user: current_user,
    status: Event.statuses.keys.sample
  )

  10.times do |i|
    EventParticipant.create!(
      user: users[i],
      event: event,
      role: EventParticipant.roles.keys.sample
    )
  end

  EventParticipant.create!(
    user: current_user,
    event: event,
    role: "organizer"
  )
end
