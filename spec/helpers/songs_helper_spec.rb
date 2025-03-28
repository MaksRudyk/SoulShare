require 'rails_helper'


describe SongsHelper, type: :helper do
  describe "#rating_color" do
    let(:song) { create(:song) }

    let(:expected_colors) do
      {
        5 => "bg-green-500",
        3 => "bg-yellow-500",
        1 => "bg-red-500"
      }
    end

    it "returns correct colors for all ratinges" do
      expected_colors.each do |rating, color|
        song.update!(rating: rating)
        expect(helper.rating_color(song.rating)).to eq(color)
      end
    end
  end
end
