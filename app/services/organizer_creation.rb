class OrganizerCreation
  # This service is responsible for creating an event participant with the role of organizer.
  # It checks if the event and user are valid and if the user is not already a participant.
  # If all conditions are met, it creates the event participant.

  class EventParticipantCreationError < StandardError
    def initialize(event_title, user_name)
      super("Failed to create organizer participant for event '#{event_title}' and user '#{user_name}'")
    end
  end

  def initialize(event)
    @event = event
    @user = event.user
  end

  def call
    return if invalid_event?

    create_event_participant
  end

  private

  def invalid_event?
    @event.nil? || @event.user.nil? || @event.event_participants.exists?(user: @user)
  end

  def create_event_participant
    event_participant = @event.event_participants.new(user: @user, role: EventParticipant::ORGANIZER).tap(&:save)

    return event_participant if event_participant.persisted?

    raise EventParticipantCreationError.new(@event.title.truncate(30), @user.name)
  end
end
