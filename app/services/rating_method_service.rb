class RatingMethodService < BaseService
  def initialize(rating)
    @rating = rating
  end

  def call
    rate_method(@rating)
  end

  private

  def rate_method(rating)
    return :patch if rating.persisted?

    :post
  end
end
