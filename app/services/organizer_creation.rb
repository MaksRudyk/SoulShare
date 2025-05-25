class OrganizerCreation
  def initialize(event)
    @event = event
    @user = event&.user
  end

  def call
    return false if @event.blank? || @user.blank? || @event.event_participants.exists?(user: @user)

    event_participant = @event.event_participants.new(user: @user, role: EventParticipant::ORGANIZER)
    if event_participant.save
      true
    else
      @event.errors.add(:organizer, "Failed to create organizer for '#{@event.title.truncate(30)}' and user '#{@user.name}'")
      false
    end
  end
end
