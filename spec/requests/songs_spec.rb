require 'rails_helper'

RSpec.describe "Songs", type: :request do
  let(:song) { create(:song, user: user) }
  let(:user) { create(:user) }
  let(:valid_attributes) { attributes_for(:song) }
  let(:invalid_attributes) { attributes_for(:song, :without_title) }

  include_context :authorize_user

  describe "GET /index" do
    it "returns http success" do
      get songs_path

      expect(response).to be_successful
    end
  end

  describe "GET /new" do
    it "returns http success" do
      get new_song_path

      expect(response).to be_successful
    end
  end

  describe "GET /show" do
    it "returns http success" do
      get song_path(song)

      expect(response).to be_successful
    end
  end


  describe "POST /create" do
    context "when song is valid" do
      it "creates an song and redirects" do
        post songs_path, params: { song: valid_attributes }

        expect(response).to be_redirect
      end
    end

    context "when song is invalid" do
      it "does not create an song and renders new with unprocessable_entity status" do
        post songs_path, params: { song: invalid_attributes }

        expect(response).to be_unprocessable
      end
    end
  end

  describe "GET /edit" do
    it "returns http success" do
      get edit_song_path(song)

      expect(response).to be_successful
    end
  end

  describe "PATCH /update" do
    context "when song is valid" do
      it "updates an song and redirects" do
        patch song_path(song), params: { song: valid_attributes }

        expect(response).to be_redirect
      end
    end

    context "when song is invalid" do
      it "does not update an song and renders new with unprocessable_entity status" do
        patch song_path(song), params: { song: invalid_attributes }

        expect(response).to be_unprocessable
      end
    end
  end

  describe "DELETE /destroy" do
    it "deletes an song and redirects" do
      delete song_path(song)

      expect(response).to be_redirect
    end

    context "when song is not destroyed" do
      before do
        allow_any_instance_of(Song).to receive(:destroy).and_return(false)
      end

      it "does not delete an song and renders show with unprocessable_entity status" do
        delete song_path(song)

        expect(response).to be_redirect
        expect(flash[:alert]).to eq "Oops! Something went wrong: "
      end
    end

    context "when user is not authorized" do
      before do
        allow_any_instance_of(Song).to receive(:user).and_return(create(:user))
      end

      it "redirects to root path with alert" do
        delete song_path(song)

        expect(response).to be_redirect
        expect(flash[:alert]).to eq "You are not authorized to edit this song"
      end
    end
  end
end
