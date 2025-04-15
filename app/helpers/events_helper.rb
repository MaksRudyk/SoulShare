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
end
