class RatingsController < ApplicationController
  before_action :authenticate_user!
  before_action :rating_changed?, only: [ :update ]

  def create
    @rating = current_user.ratings.new(rating_params)
    @song =  song_resource

    if @rating.update(rating_params) && @rating.errors.empty?
      flash.now[:notice] = "Rating created successfully"
      status = :ok
    else
      flash.now[:alert] = "Error: #{@rating.errors.full_messages.join(", ")}"
      status = :unprocessable_entity
    end

    render "ratings/update_rating", locals: { rating: @rating }, status:
  end

  def update
    @rating = resource
    @song =  song_resource

    if @rating.update(rating_params) && @rating.errors.empty?
      flash.now[:notice] = "Rating updated successfully"
      status = :ok
    else
      flash.now[:alert] = "Error: #{@rating.errors.full_messages.join(", ")}"
      status = :unprocessable_entity
    end

    render "ratings/update_rating", locals: { rating: @rating }, status:
  end

  def destroy
    @rating = resource
    @song =  song_resource

    if @rating.destroy
      redirect_to @song, status: :see_other, notice: "Rating was successfully destroyed"
    else
      redirect_to @song, status: :unprocessable_entity, alert: "Rating was not destroyed"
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
    if resource.score == rating_params[:score].to_i
      head :no_content
    end
  end

  def rating_params
    params.require(:rating).permit(:song_id, :score)
  end
end
