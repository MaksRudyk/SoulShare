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
  end

  def create
    @song = Song.new(song_params)
    @song.user = current_user

    respond_to do |format|
      if @song.save
        format.html { redirect_to @song, notice: "Song was successfully created" }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def edit
    @song = Song.find(params[:id])
  end

  def update
    @song = Song.find(params[:id])

    respond_to do |format|
      if @song.update(song_params)
        format.html { redirect_to @song, notice: "Song was successfully updated" }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @song = Song.find(params[:id])

    @song.destroy!
    respond_to do |format|
      format.html { redirect_to songs_path, status: :see_other, notice: "Song was successfully destroyed" }
    end
  end

  private

  def song_params
    params.require(:song).permit(:title, :author, :lyrics, :genre)
  end
end
