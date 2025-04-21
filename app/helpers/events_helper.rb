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

  def event_form_url(event)
    controller_namespace = controller.class.name.deconstantize.downcase

    if event.persisted?
      controller_namespace == "admin" ? admin_event_path(event) : event_path(event)
    else
      controller_namespace == "admin" ? admin_events_path : events_path
    end
  end
end
