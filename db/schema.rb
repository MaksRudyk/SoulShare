# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.2].define(version: 2025_03_29_231209) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  # Custom types defined in this database.
  # Note that some types may not work with other database engines. Be careful if changing database.
  create_enum "comment_moderation_action", ["remove", "block", "unblock"]
  create_enum "event_mode", ["automatic", "controlled"]
  create_enum "event_participant_role", ["organizer", "performer", "moderator", "guest"]
  create_enum "event_status", ["draft", "open", "canceled"]
  create_enum "user_role", ["user", "admin"]

  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "comment_moderations", force: :cascade do |t|
    t.bigint "comment_id", null: false
    t.bigint "moderator_id", null: false
    t.enum "action", default: "block", null: false, enum_type: "comment_moderation_action"
    t.text "reason", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["comment_id"], name: "index_comment_moderations_on_comment_id"
    t.index ["moderator_id"], name: "index_comment_moderations_on_moderator_id"
  end

  create_table "comments", force: :cascade do |t|
    t.bigint "event_participant_id"
    t.bigint "event_id", null: false
    t.text "content", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["event_id"], name: "index_comments_on_event_id"
    t.index ["event_participant_id"], name: "index_comments_on_event_participant_id"
  end

  create_table "event_participants", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.enum "role", default: "guest", null: false, enum_type: "event_participant_role"
    t.boolean "is_private", default: false, null: false
    t.boolean "is_commenting_disabled", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "event_id"
    t.index ["event_id"], name: "index_event_participants_on_event_id"
    t.index ["user_id", "event_id"], name: "index_event_participants_on_user_id_and_event_id", unique: true
    t.index ["user_id"], name: "index_event_participants_on_user_id"
  end

  create_table "event_songs", force: :cascade do |t|
    t.bigint "song_id", null: false
    t.bigint "event_participant_id"
    t.boolean "is_performed", default: false, null: false
    t.integer "order", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "event_id", null: false
    t.index ["event_id", "order"], name: "index_event_songs_on_event_id_and_order", unique: true
    t.index ["event_id"], name: "index_event_songs_on_event_id"
    t.index ["event_participant_id"], name: "index_event_songs_on_event_participant_id"
    t.index ["song_id"], name: "index_event_songs_on_song_id"
  end

  create_table "events", force: :cascade do |t|
    t.string "title", null: false
    t.text "description"
    t.datetime "starts_at", null: false
    t.datetime "ends_at", null: false
    t.bigint "location_id"
    t.enum "status", default: "draft", null: false, enum_type: "event_status"
    t.bigint "user_id", null: false
    t.bigint "current_song_id"
    t.bigint "current_performer_id"
    t.enum "mode", default: "automatic", null: false, enum_type: "event_mode"
    t.boolean "comments_enabled", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["current_performer_id"], name: "index_events_on_current_performer_id"
    t.index ["current_song_id"], name: "index_events_on_current_song_id"
    t.index ["location_id"], name: "index_events_on_location_id"
    t.index ["user_id"], name: "index_events_on_user_id"
  end

  create_table "favorites", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "song_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["song_id"], name: "index_favorites_on_song_id"
    t.index ["user_id", "song_id"], name: "index_favorites_on_user_id_and_song_id", unique: true
    t.index ["user_id"], name: "index_favorites_on_user_id"
  end

  create_table "locations", force: :cascade do |t|
    t.string "name", null: false
    t.text "address", null: false
    t.string "city", null: false
    t.string "country", null: false
    t.decimal "lat", precision: 9, scale: 6, null: false
    t.decimal "lng", precision: 9, scale: 6, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "ratings", force: :cascade do |t|
    t.bigint "user_id"
    t.bigint "song_id", null: false
    t.integer "rating", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["song_id"], name: "index_ratings_on_song_id"
    t.index ["user_id", "song_id"], name: "index_ratings_on_user_id_and_song_id", unique: true
    t.index ["user_id"], name: "index_ratings_on_user_id"
  end

  create_table "songs", force: :cascade do |t|
    t.string "title", null: false
    t.string "author", null: false
    t.text "lyrics"
    t.text "chords"
    t.string "genre", null: false
    t.float "rating", default: 0.0, null: false
    t.bigint "user_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_songs_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "name", null: false
    t.string "bio"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.enum "role", default: "user", null: false, enum_type: "user_role"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "comment_moderations", "comments"
  add_foreign_key "comment_moderations", "event_participants", column: "moderator_id"
  add_foreign_key "comments", "event_participants"
  add_foreign_key "comments", "events"
  add_foreign_key "event_participants", "events"
  add_foreign_key "event_participants", "users"
  add_foreign_key "event_songs", "event_participants"
  add_foreign_key "event_songs", "events"
  add_foreign_key "event_songs", "songs"
  add_foreign_key "events", "event_participants", column: "current_performer_id"
  add_foreign_key "events", "event_songs", column: "current_song_id"
  add_foreign_key "events", "locations"
  add_foreign_key "events", "users"
  add_foreign_key "favorites", "songs"
  add_foreign_key "favorites", "users"
  add_foreign_key "ratings", "songs"
  add_foreign_key "ratings", "users"
  add_foreign_key "songs", "users"
end
