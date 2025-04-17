class CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :user_participated?, only: [ :create, :update, :destroy ]

  def create
    @event = event_resource
    @comment = current_event_participant.comments.new(comment_params)

    if @comment.save
      flash.now[:notice] = "Comment created successfully"

      render "comments/create", locals: { event: event_resource, comment: @comment }, status: :ok
    else
      render "comments/create", locals: { event: event_resource, comment: @comment }, status: :unprocessable_entity
    end
  end

  def update
    if @comment.update(comment_params)
      redirect_to @comment, notice: "Comment was successfully updated."
    else
      render :edit
    end
  end

  def destroy
    @comment.destroy
    redirect_to comments_url, notice: "Comment was successfully destroyed."
  end

  private

  def event_collection
    Event.all
  end

  def event_resource
    event_collection.find(params[:event_id])
  end

  def collection
    event_resource.comments
  end

  def resource
    collection.find(params[:id])
  end

  def current_event_participant
    event_resource.event_participants.find_by(user: current_user)
  end

  def user_participated?
    return if current_event_participant.present?

    redirect_to event_resource, alert: "You must be a participant to comment on this event."
  end


  def comment_params
    params.require(:comment).permit(:content, :event_id)
  end
end
