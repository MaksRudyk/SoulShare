class RatingMethodService < BaseService
  include Rails.application.routes.url_helpers
  include ActionView::Helpers::FormHelper

  def initialize(rating)
    @rating = rating
    @song = rating.song
  end

  def call
    Rating::MAX_SCORE.times.map { |index| rating_link(@rating, index, @song) }.join.html_safe
  end

  private


  def rating_class(rating, index)
    if rating.score.nil? || index >= rating.score
      "fa-regular"
    else
      "fa-solid"
    end
  end

  def rating_link(rating, index, song)
    button_to(
      polymorphic_path([ song, rating ]),
      method: rate_method(rating),
      params: { rating: { score: index + 1, song_id: song.id } }
    ) do
      content_tag(:i, nil, class: "#{rating_class(rating, index)} fa-star fa-lg text-primary hover:text-accent transition-colors mx-0.5")
    end
  end

  def rate_method(rating)
    return :patch if rating.persisted?

    :post
  end
end
