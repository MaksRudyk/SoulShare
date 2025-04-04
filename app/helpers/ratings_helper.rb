module RatingsHelper
  def rating_class(rating, index)
    if rating.rating.nil? || index >= rating.rating
      "fa-regular"
    else
      "fa-solid"
    end
  end
end
