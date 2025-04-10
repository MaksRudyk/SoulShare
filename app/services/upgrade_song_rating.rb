class UpgradeSongRating < BaseService
  def initialize(song)
    @song = song
  end

  def call
    rating = average_rating

    return if !@song.update(rating: rating)

    @song
  end

  private

  def average_rating
    ratings = @song.ratings.map(&:score).compact
    return 0 if ratings.empty?

    ratings.sum / ratings.length.to_f
  end
end
