require 'rails_helper'


describe EventsHelper, type: :helper do
  describe "#status_color" do
    let(:event) { create(:event) }

    let(:expected_colors) do
      {
        "open" => "bg-green-500",
        "draft"   => "bg-gray-500",
        "canceled"  => "bg-red-500"
      }
    end

    it "returns correct colors for all statuses" do
      expected_colors.each do |status, color|
        event.update!(status: status)
        expect(helper.status_color(event.status)).to eq(color)
      end
    end
  end
end
