class SongsController < ApplicationController
  before_action :authenticate_user!, except: [ :index, :show ]

  def index
    @songs = collection
  end

  def new
    @song = Song.new
  end

  def show
    @song = resource
  end

  def create
    @song = current_user.songs.new(song_params)

    if @song.save
      redirect_to @song, notice: "Song was successfully created"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @song = resource
  end

  def update
    @song = resource

    if @song.update(song_params)
      redirect_to @song, notice: "Song was successfully updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @song = resource

    if @song.destroy
      redirect to songs_path, notice: "Song was successfully destroyed"
    else
      redirect_to @song, alert: "Oops! Something went wrong"
    end

    redirect_to songs_path, status: :see_other, notice: "Song was successfully destroyed"
  end

  private

  def collection
    Song.all
  end

  def resource
    collection.find(params[:id])
  end

  def song_params
    params.require(:song).permit(:title, :author, :lyrics, :genre)
  end
end
