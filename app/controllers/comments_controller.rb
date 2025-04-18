class CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :user_participated?
  before_action :comment_ownership!, only: [ :edit, :update, :destroy ]

  def show
    @event = event_resource
    @comment = resource

    render "comments/show", locals: { event: @event, comment: @comment }
  end
  def create
    @event = event_resource
    @comment = current_event_participant.comments.new(comment_params)

    if @comment.save
      flash.now[:notice] = "Comment created successfully"
      status = :ok
    else
      status = :unprocessable_entity
    end

    render "comments/create", locals: { event: @event, comment: @comment }, status:
  end

  def edit
    @event = event_resource
    @comment = resource

    render "comments/edit", locals: { event: @event, comment: @comment }
  end

  def update
    @event = event_resource
    @comment = resource

    if @comment.update(comment_params)
      flash.now[:notice] = "Comment updated successfully"

      status = :ok
    else
      status = :unprocessable_entity
    end

    render "comments/update", locals: { event: @event, comment: @comment, status: status }, status:
  end

  def destroy
    @comment = resource

    if @comment.destroy
      flash.now[:notice] = "Comment deleted successfully"

      status = :ok
    else
      flash.now[:alert] = "Failed to delete comment"

      status = :unprocessable_entity
    end

    render "comments/destroy", locals: { comment: @comment, status: status }, status:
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

    flash.now[:alert] = "You must be a participant to comment on this event"
    render "comments/unauthorized", status: :forbidden
  end

  def comment_ownership!
    return if current_event_participant.organizer?
    return if current_event_participant == resource.event_participant

    flash.now[:alert] = "You are not authorized to perform this action"
    render "comments/unauthorized", status: :forbidden
  end

  def comment_params
    params.require(:comment).permit(:content, :event_id)
  end
end
