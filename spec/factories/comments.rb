FactoryBot.define do
  factory :comment do
    content { "Test content" }
    event
    user

  end
end
