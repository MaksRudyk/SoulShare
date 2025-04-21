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

  describe "#event_form_url" do
    let(:event) { create(:event) }

    context "when event is persisted" do
      it "returns the correct path for admin namespace" do
        allow(controller).to receive(:class).and_return(Admin::EventsController)

        expect(helper.event_form_url(event)).to eq(admin_event_path(event))
      end

      it "returns the correct path for non-admin namespace" do
        allow(controller).to receive(:class).and_return(EventsController)

        expect(helper.event_form_url(event)).to eq(event_path(event))
      end
    end

    context "when event is new" do
      it "returns the correct path for admin namespace" do
        allow(controller).to receive(:class).and_return(Admin::EventsController)

        expect(helper.event_form_url(Event.new)).to eq(admin_events_path)
      end

      it "returns the correct path for non-admin namespace" do
        allow(controller).to receive(:class).and_return(EventsController)

        expect(helper.event_form_url(Event.new)).to eq(events_path)
      end
    end
  end
end
