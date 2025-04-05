class RatingsController < ApplicationController
  before_action :authenticate_user!

  def create
    @rating = current_user.ratings.new(rating_params)
    @song =  song_resource

    if @rating.save

      if UpgradeSongRating.call(@song)
        flash.now[:notice] = "Rating created successfully"

        render turbo_stream: [
          turbo_stream.replace("star_rating", partial: "ratings/partials/shared/star_rate"),
          turbo_stream.prepend("flash", partial: "shared/flash"),
          turbo_stream.update("rating-count", @song.rating)
        ]
      else
        redirect_to @song, status: :unprocessable_entity, alert: "You rated song, but rating was not updated"
      end
    else
      redirect_to @song, status: :unprocessable_entity, alert: "Rating was not created"
    end
  end

  def update
    @rating = resource
    @song =  song_resource

    if !rating_changed?
      head :no_content
      return
    end

    if @rating.update(rating_params)
      if UpgradeSongRating.call(@song)
        flash.now[:notice] = "Rating updated successfully"

        render turbo_stream: [
          turbo_stream.replace("star_rating", partial: "ratings/partials/shared/star_rate"),
          turbo_stream.prepend("flash", partial: "shared/flash"),
          turbo_stream.update("rating-count", @song.rating)
        ]
      else
        redirect_to @song, status: :unprocessable_entity, alert: "You rated song, but rating was not updated"
      end
    else
      render :edit, status: :unprocessable_entity, alert: "Rating was not updated"
    end
  end

  def destroy
    @rating = resource
    @song =  song_resource

    if @rating.destroy!
      redirect_to @song, status: :see_other, notice: "Rating was successfully destroyed"
    else
      redirect_to @song, status: :unprocessable_entity, notice: "Rating was not destroyed"
    end
  end

  private

  def collection
    Rating.all
  end

  def resource
    collection.find(params[:id])
  end

  def song_resource
    Song.find(params[:song_id])
  end

  def rating_changed?
    @rating.rating != rating_params[:rating].to_i
  end

  def rating_params
    params.require(:rating).permit(:song_id, :rating)
  end
end
