class EventsSearch
  def initialize(params, events)
    @params = params
    @events = events
  end

  def search
    chewy_indexes
      .query(query_conditions)
      .filter(event_filter)
      .order(order_conditions)
      .objects
      .compact
  end

  private

  def chewy_indexes
    EventsIndex
  end

  def query
    @params[:query].presence || "*"
  end

  def status
    @params[:status_search].presence
  end

  def query_conditions
    {
    query_string: {
        query: query,
        fields: [ "title^2", "description" ],
        default_operator: "AND",
        fuzziness: "AUTO"
      }
    }
  end

  def event_filter
    return {} if status.blank?

    { terms: { status: [ status ] } }
  end

  def order_conditions
    { starts_at: :desc }
  end
end
