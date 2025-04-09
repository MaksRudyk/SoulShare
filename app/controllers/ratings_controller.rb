class RatingsController < ApplicationController
  before_action :authenticate_user!

  def create
    @rating = current_user.ratings.new(rating_params)
    @song =  song_resource

    if @rating.save
      respond_to do |format|
        flash.now[:notice] = "Rating created successfully"

        format.turbo_stream { render "ratings/update_rating" }
      end
    else
      redirect_to @song, status: :unprocessable_entity, alert: "Rating was not created"
    end

  rescue UpgradeSongRating::UpgradeSongRatingError => e
    redirect_to @song, alert: e.message
  end

  def update
    @rating = resource
    @song =  song_resource

    if !rating_changed?
      head :no_content
      return
    end

    if @rating.update(rating_params)
      respond_to do |format|
        flash.now[:notice] = "Rating updated successfully"

        format.turbo_stream { render "ratings/update_rating" }
      end
    else
      render :edit, status: :unprocessable_entity, alert: "Rating was not updated"
    end

  rescue UpgradeSongRating::UpgradeSongRatingError => e
    redirect_to @song, alert: e.message
  end

  def destroy
    @rating = resource
    @song =  song_resource

    if @rating.destroy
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
    @rating.score != rating_params[:score].to_i
  end

  def rating_params
    params.require(:rating).permit(:song_id, :score)
  end
end
