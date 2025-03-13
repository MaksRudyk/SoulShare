FactoryBot.define do
  factory :comment do
    content { "Test content" }
    event
    user

    after(:build) do |comment|
      comment.update(user_name: comment.user.name) unless comment.user.nil?
    end
  end
end
