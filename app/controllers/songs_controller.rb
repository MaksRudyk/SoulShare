class SongsController < ApplicationController
  before_action :authenticate_user!, except: [ :index, :show ]

  def index
    @songs = Song.all
  end

  def new
    @song = Song.new
  end

  def show
    @song = Song.find(params[:id])
    @rating = rating
  end

  def create
    @song = Song.new(song_params)
    @song.user = current_user

    if @song.save
      redirect_to @song, notice: "Song was successfully created"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @song = Song.find(params[:id])
  end

  def update
    @song = Song.find(params[:id])

    if @song.update(song_params)
      redirect_to @song, notice: "Song was successfully updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @song = Song.find(params[:id])

    @song.destroy!

    redirect_to songs_path, status: :see_other, notice: "Song was successfully destroyed"
  end

  private

  def rating
    if current_user.ratings.exists?(song: @song)
      @rating = current_user.ratings.find_by(song: @song)
    else
      @rating = Rating.new
    end
  end

  def song_params
    params.require(:song).permit(:title, :author, :lyrics, :genre)
  end
end
