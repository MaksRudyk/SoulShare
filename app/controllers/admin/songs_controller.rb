class Admin::SongsController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin

  def index
    @songs = collection
  end

  def edit
    @song = resource
  end

  def update
    @song = resource

    if @song.update(song_params)
      redirect_to admin_songs_path, notice: "Song was successfully updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @song = resource

    if @song.destroy
      redirect_to admin_songs_path, status: :see_other, notice: "Song was successfully destroyed"
    else
      redirect_to admin_songs_path, status: :see_other, alert: "Song could not be destroyed"
    end
  end

  private

  def collection
    Song.ordered
  end

  def resource
    collection.find(params[:id])
  end

  def require_admin
    return if true_user.admin?

    redirect_to root_path, alert: "You are not authorized to view this page"
  end

  def song_params
    params.require(:song).permit(:title, :author, :lyrics, :genre)
  end
end
