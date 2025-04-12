class EventsIndex < Chewy::Index
  settings analysis: {
    analyzer: {
      title: {
        tokenizer: "standard",
        filter: [ "lowercase", "asciifolding" ]
      }
    }
  }

  index_scope Event

  field :title, type: "text"
  field :description, type: "text"
  field :starts_at, type: "date"
  field :ends_at, type: "date"
  field :status, type: "keyword" # For exact matching (e.g., "draft", "published")
  field :mode, type: "keyword" # For exact matching (e.g., "automatic")
  field :comments_enabled, type: "boolean"
end
