module EventsHelper
  def status_color(status)
    case status
    when "open"
      "bg-green-500"
    when "draft"
      "bg-gray-500"
    when "canceled"
      "bg-red-500"
    end
  end

  def search_results(events)
    "Found #{events.count} #{events.count == 1 ? "event" : "events"}"
  end

  def user_can_edit?(event_participant)
    user_signed_in? && @current_user_participant.present? && (@current_user_participant.organizer? || @current_user_participant.eql?(event_participant))
  end
end
