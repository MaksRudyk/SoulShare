module SongsHelper
  def rating_color(rating)
    case rating
    when 4..5
      "bg-green-500"
    when 2.1..4
      "bg-yellow-500"
    when 0..2
      "bg-red-500"
    end
  end
end
