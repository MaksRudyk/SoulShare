class CreateEventWithOrganizer
  def initialize(event)
    @event = event
  end

  def call
    ActiveRecord::Base.transaction do
      raise ActiveRecord::Rollback if !@event.save || !OrganizerCreation.new(@event).call

      @event
    end
  end
end
