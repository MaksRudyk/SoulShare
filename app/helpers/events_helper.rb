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

  def user_can_edit?(event_participant)
    user_signed_in? && @current_user_participant.present? && (@current_user_participant.organizer? || @current_user_participant.eql?(event_participant))
  end

  def event_form_url(event)
    controller_namespace = controller.class.name.deconstantize.downcase

    if event.persisted?
      controller_namespace == "admin" ? admin_event_path(event) : event_path(event)
    else
      controller_namespace == "admin" ? admin_events_path : events_path
    end
  end
end
