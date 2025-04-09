class UpgradeSongRating < BaseService
  class UpgradeSongRatingError < StandardError
    def message
      "Song rating not updated"
    end
  end

  def initialize(song)
    @song = song
  end

  def call
    rating = average_rating

    raise UpgradeSongRatingError if !@song.update(rating: rating)

    @song
  end

  private

  def average_rating
    ratings = @song.ratings.map(&:score).compact
    return 0 if ratings.empty?

    ratings.sum / ratings.length.to_f
  end
end
