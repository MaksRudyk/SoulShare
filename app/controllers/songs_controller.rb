class SongsController < ApplicationController
  before_action :authenticate_user!, except: [ :index, :show ]
  before_action :check_role, only: [ :edit, :update, :destroy ]

  def index
    @songs = collection
  end

  def new
    @song = Song.new
  end

  def show
    @song = resource
    @rating = @song.ratings.find_or_initialize_by(user: current_user)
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
      redirect_to songs_path, notice: "Song was successfully destroyed"
    else
      redirect_to @song, alert: "Oops! Something went wrong: #{@song.errors.full_messages.join(', ')}"
    end
  end

  private

  def collection
    Song.ordered
  end

  def resource
    collection.find(params[:id])
  end

  def check_role
    return if current_user == resource.user

    redirect_to songs_path, alert: "You are not authorized to edit this song"
  end

  def song_params
    params.require(:song).permit(:title, :author, :lyrics, :genre)
  end
end
