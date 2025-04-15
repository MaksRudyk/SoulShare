require 'rails_helper'

RSpec.describe "EventSongs", type: :request do
  let(:event) { create(:event) }
  let(:user) { create(:user) }
  let(:song) { create(:song) }
  let(:order) { Faker::Number.between(from: 1, to: 10) }
  let(:duplicate_attributes) { attributes_for(:event_song, event_id: event.id, order: order, song_id: song.id) }
  let(:valid_attributes) { attributes_for(:event_song, song_id: song.id) }
  let(:invalid_attributes) { attributes_for(:event_song, song_id: nil) }
  let!(:event_participant) { create(:event_participant, :organizer, event: event, user: user) }
  let!(:event_song) { create(:event_song, event: event, order: order) }

  before do
    sign_in user
  end

  describe "GET /new" do
    it "returns http success" do
      get new_event_event_song_path(event)

      expect(response).to be_successful
    end
  end

  describe "POST /create" do
    context "when event song is valid" do
      it "creates a event song and redirects" do
        post event_event_songs_path(event), params: { event_song: valid_attributes }

        expect(response).to redirect_to(event)
        expect(EventSong.count).to eq(2)
        expect(flash[:notice]).to eq "Event song was successfully created"
      end

      it "throws an error when order duplicated" do
        post event_event_songs_path(event), params: { event_song: duplicate_attributes }

        expect(response).to be_unprocessable
        expect(EventSong.count).to eq(1)
      end
    end

    context "when event song is invalid" do
      it "does not create event song and renders new with unprocessable_entity status" do
        post event_event_songs_path(event), params: { event_song: invalid_attributes }

        expect(response).to be_unprocessable
        expect(EventSong.count).to eq(1)
      end
    end
  end

  describe "GET /edit" do
    it "returns http success" do
      get edit_event_event_song_path(event, event_song)

      expect(response).to be_successful
    end

    it "redirects to event when guest" do
      event_participant.update(role: "guest")
      get edit_event_event_song_path(event, event_song)

      expect(response).to redirect_to(event)
      expect(flash[:notice]).to eq "You don't have permission to edit this event song"
    end
  end

  describe "PATCH /update" do
    context "when event song is valid" do
      it "updates event song and redirects" do
        patch event_event_song_path(event, event_song), params: { event_song: valid_attributes }

        expect(response).to redirect_to(event_path(event))
        expect(flash[:notice]).to eq "Event song was successfully updated"
      end
    end

    context "when event song is invalid" do
      it "does not update the event song and renders edit with unprocessable_entity status" do
        patch event_event_song_path(event, event_song), params: { event_song: invalid_attributes }

        expect(response).to be_unprocessable
      end
    end
  end

  describe "DELETE /destroy" do
    it "deletes event song and redirects" do
      delete event_event_song_path(event, event_song)

      expect(response).to redirect_to(event)
      expect(flash[:notice]).to eq "Event song was successfully destroyed"
    end
    context "when reorder service fails" do
      let!(:event_song_2) { create(:event_song, event: event, order: order + 1) }
      let!(:event_song_3) { create(:event_song, event: event, order: order + 2) }

      before do
        allow_any_instance_of(EventSong).to receive(:update).and_return(false)
      end

      it "deletes event song but not updates order" do
        delete event_event_song_path(event, event_song)

        expect(response).to redirect_to(event)
        expect(flash[:alert]).to eq "Oops! Errors happened when destroy: Deleted, but couldn't update order of other songs"
      end
    end
  end
end
