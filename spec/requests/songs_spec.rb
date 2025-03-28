require 'rails_helper'

RSpec.describe "Songs", type: :request do
  let(:song) { create(:song) }
  let(:user) { create(:user) }
  let(:valid_attributes) { attributes_for(:song) }
  let(:invalid_attributes) { attributes_for(:song, :without_title) }


  before do
    sign_in user
  end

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
        patch song_path(song), params: { song: attributes_for(:song, :without_title) }

        expect(response).to be_unprocessable
      end
    end
  end

  describe "DELETE /destroy" do
    it "deletes an song and redirects" do
      delete song_path(song)

      expect(response).to be_redirect
    end
  end
end
