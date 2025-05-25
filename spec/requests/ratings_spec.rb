require 'rails_helper'

describe "Ratings", type: :request do
  let(:song) { create(:song) }
  let(:rating) { create(:rating, user: user) }
  let(:valid_attributes) { attributes_for(:rating, score: (rating.score % Rating::MAX_SCORE) + 1, song_id: song.id) }
  let(:invalid_attributes) { attributes_for(:rating, :without_score, song_id: song.id) }

  include_context :authorize_user

  describe "POST /create" do
    context "with valid parameters" do
      it "creates a new Rating" do
        post song_ratings_path(song, format: :turbo_stream), params: { rating: valid_attributes }

        expect(response).to be_successful
        expect(Rating.count).to eq(2)
        expect(flash[:notice]).to eq "Rating created successfully"
      end

      context "with errors updating song rating" do
        before do
          allow_any_instance_of(Song).to receive(:update).and_return(false)
        end

        it "creates a new Rating but Song rating throws an error" do
          post song_ratings_path(song, format: :turbo_stream), params: { rating: valid_attributes }

          expect(flash[:alert]).to eq "Error: Song rating not updated"
        end
      end
    end

    context "with invalid parameters" do
      it "does not create a new Rating" do
        post song_ratings_path(song, format: :turbo_stream), params: { rating: invalid_attributes }

        expect(response).to be_unprocessable
        expect(Rating.count).to eq(0)
        expect(flash[:alert]).to eq "Error: Score can't be blank, Score is not a number"
      end
    end
  end

  describe "PATCH /update" do
    context "with valid parameters" do
      it "updates the requested rating" do
        patch song_rating_path(song, rating, format: :turbo_stream), params: { rating: valid_attributes }

        expect(response).to be_successful
        expect(flash[:notice]).to eq "Rating updated successfully"
      end

      it "does not update the requested rating if score is not changed" do
        patch song_rating_path(song, rating, format: :turbo_stream), params: { rating: { score: rating.score } }

        expect(response).to be_no_content
        expect(flash[:notice]).to be_nil
      end

      context "with errors updating song rating" do
        before do
          allow_any_instance_of(Song).to receive(:update).and_return(false)
        end

        it "updates Rating but Song rating throws an error" do
          patch song_rating_path(song, rating, format: :turbo_stream), params: { rating: valid_attributes }

          expect(flash[:alert]).to eq "Error: Song rating not updated"
        end
      end
    end

    context "with invalid parameters" do
      it "does not update the requested rating" do
        patch song_rating_path(song, rating, format: :turbo_stream), params: { rating: invalid_attributes }

        expect(response).to be_unprocessable
        expect(flash[:alert]).to eq "Error: Score can't be blank, Score is not a number"
      end
    end
  end

  describe "DELETE /destroy" do
    it "destroys the requested rating" do
      delete song_rating_path(song, rating)

      expect(response).to redirect_to(song)
      expect(flash[:notice]).to eq "Rating was successfully destroyed"
      expect(Rating.exists?(rating.id)).to be_falsey
    end

    context "with errors updating song rating" do
      before do
        allow_any_instance_of(Song).to receive(:update).and_return(false)
      end

      it "does not destroy the requested rating" do
        allow_any_instance_of(Rating).to receive(:destroy).and_return(false)

        delete song_rating_path(song, rating)

        expect(response).to be_unprocessable
        expect(flash[:alert]).to eq "Rating was not destroyed"
      end
    end
  end
end
