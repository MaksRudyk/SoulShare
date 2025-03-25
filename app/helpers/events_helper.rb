module EventsHelper
  def status_color(status)
    case status
    when "planned"
      "bg-yellow-500"
    when "ongoing"
      "bg-green-500"
    when "completed"
      "bg-gray-500"
    when "canceled"
      "bg-red-500"
    else
      "bg-gray-500"
    end
  end
end
