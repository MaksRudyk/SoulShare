require 'rails_helper'

RSpec.describe "Comments", type: :request do
  let(:user) { create(:user) }
  let(:event) { create(:event) }
  let(:valid_attributes) { attributes_for(:comment, event_id: event.id) }
  let(:invalid_attributes) { attributes_for(:comment, content: nil) }

  before do
    sign_in user
  end

  describe "POST /create" do
    context "when user is a participant" do
      let!(:event_participant) { create(:event_participant, user: user, event: event) }

      context "with valid params" do
        it "creates a comment and returns success" do
          post event_comments_path(event, format: :turbo_stream), params: { comment: valid_attributes }

          expect(response).to be_successful
          expect(flash[:notice]).to eq "Comment created successfully"
          expect(event.comments.count).to eq(1)
        end
      end

      context "with invalid params" do
        it "does not create a comment and returns unprocessable_entity" do
          post event_comments_path(event, format: :turbo_stream), params: { comment: invalid_attributes }

          expect(response).to be_unprocessable
          expect(response.body).to include("invalid-feedback")
          expect(event.comments.count).to eq(0)
        end
      end
    end

    context "when user is not a participant" do
      it "returns forbidden" do
        post event_comments_path(event, format: :turbo_stream), params: { comment: valid_attributes }

        expect(response).to be_forbidden
        expect(flash[:alert]).to eq("You must be a participant to comment on this event")
      end
    end
  end

  describe "PATCH /update" do
    let(:event_participant) { create(:event_participant, :organizer, user: user, event: event) }
    let(:comment) { create(:comment, event_participant: event_participant, event: event) }

    context "when user is the comment owner" do
      context "with valid params" do
        it "updates the comment and returns success" do
          patch event_comment_path(event, comment, format: :turbo_stream), params: { comment: valid_attributes }

          expect(response).to be_successful
          expect(flash[:notice]).to eq "Comment updated successfully"
        end
      end

      context "with invalid params" do
        it "does not update the comment and returns unprocessable_entity" do
          patch event_comment_path(event, comment, format: :turbo_stream), params: { comment: invalid_attributes }

          expect(response).to be_unprocessable
          expect(response.body).to include("invalid-feedback")
        end
      end
    end

    context "when user is not the comment owner" do
      let(:other_comment) { create(:comment, event: event) }

      before do
        event_participant.update(role: EventParticipant::GUEST)
      end

      it "returns forbidden" do
        patch event_comment_path(event, other_comment, format: :turbo_stream), params: { comment: valid_attributes }

        expect(response).to be_forbidden
        expect(flash[:alert]).to eq("You are not authorized to perform this action")
      end
    end
  end

  describe "DELETE /destroy" do
    let!(:event_participant) { create(:event_participant, :guest, user: user, event: event) }
    let(:comment) { create(:comment, event_participant: event_participant, event: event) }

    context "when user is the comment owner" do
      it "deletes the comment and returns success" do
        delete event_comment_path(event, comment, format: :turbo_stream)

        expect(response).to be_successful
        expect(flash[:notice]).to eq "Comment deleted successfully"
        expect(event.comments.count).to eq(0)
      end
    end

    context "when user is not the comment owner" do
      let(:other_comment) { create(:comment, event: event) }

      it "returns forbidden" do
        delete event_comment_path(event, other_comment, format: :turbo_stream)

        expect(response).to be_forbidden
        expect(flash[:alert]).to eq("You are not authorized to perform this action")
      end
    end

    context "when destroy fails" do
      before do
        allow_any_instance_of(Comment).to receive(:destroy).and_return(false)
      end

      it "returns unprocessable_entity" do
        delete event_comment_path(event, comment, format: :turbo_stream)

        expect(response).to be_unprocessable
        expect(flash[:alert]).to eq "Failed to delete comment"
      end
    end
  end

  describe "GET /edit" do
    let!(:event_participant) { create(:event_participant, :guest, user: user, event: event) }
    let(:comment) { create(:comment, event_participant: event_participant, event: event) }

    context "when user is the comment owner" do
      it "returns http success" do
        get edit_event_comment_path(event, comment, format: :turbo_stream)

        expect(response).to be_successful
        expect(response.body).to include("Edit comment")
      end
    end

    context "when user is not the comment owner" do
      let(:other_comment) { create(:comment, event: event) }

      it "returns forbidden" do
        get edit_event_comment_path(event, other_comment, format: :turbo_stream)

        expect(response).to be_forbidden
        expect(flash[:alert]).to eq("You are not authorized to perform this action")
      end
    end
  end

  describe "GET /show" do
    let(:comment) { create(:comment, event: event) }

    context "when user is a participant" do
      let!(:event_participant) { create(:event_participant, user: user, event: event) }

      it "returns http success" do
        get event_comment_path(event, comment, format: :turbo_stream)

        expect(response).to be_successful
        expect(response.body).to include(comment.content)
      end
    end

    context "when user is not a participant" do
      it "returns forbidden" do
        get event_comment_path(event, comment, format: :turbo_stream)

        expect(response).to be_forbidden
        expect(flash[:alert]).to eq("You must be a participant to comment on this event")
      end
    end
  end
end
