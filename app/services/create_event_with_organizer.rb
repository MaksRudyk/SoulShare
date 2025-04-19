class CreateEventWithOrganizer
  def initialize(event)
    @event = event
  end

  def call
    ActiveRecord::Base.transaction do
      @event.save!

      OrganizerCreation.new(@event).call
    end

    true
  rescue StandardError => e
    @event&.destroy
    @event.errors.add(:base, "Event creation failed: #{e.message}")

    false
  end
end
