module CommentsHelper
  def can_modify_comment?(event, comment)
    participant = event.event_participants.find_by(user: current_user)

    return false if !user_signed_in?

    current_user.admin? ||
    participant&.organizer? ||
    participant == comment.event_participant
  end
end
