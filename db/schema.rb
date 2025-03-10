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

ActiveRecord::Schema[7.2].define(version: 2025_03_10_193004) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "comment_moderations", force: :cascade do |t|
    t.bigint "comment_id", null: false
    t.bigint "moderator_id", null: false
    t.integer "action", default: 1, null: false
    t.text "reason", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["comment_id"], name: "index_comment_moderations_on_comment_id"
    t.index ["moderator_id"], name: "index_comment_moderations_on_moderator_id"
  end

  create_table "comments", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "event_id", null: false
    t.text "content", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["event_id"], name: "index_comments_on_event_id"
    t.index ["user_id"], name: "index_comments_on_user_id"
  end

  create_table "event_participants", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.integer "role", default: 3, null: false
    t.boolean "is_private", default: false
    t.boolean "is_commenting_disabled", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "event_id", null: false
    t.index ["event_id"], name: "index_event_participants_on_event_id"
    t.index ["user_id", "event_id"], name: "index_event_participants_on_user_id_and_event_id", unique: true
    t.index ["user_id"], name: "index_event_participants_on_user_id"
  end

  create_table "event_songs", force: :cascade do |t|
    t.bigint "song_id", null: false
    t.bigint "event_participant_id", null: false
    t.boolean "is_performed", default: false
    t.integer "order", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "event_id", null: false
    t.index ["event_id"], name: "index_event_songs_on_event_id"
    t.index ["event_participant_id"], name: "index_event_songs_on_event_participant_id"
    t.index ["song_id"], name: "index_event_songs_on_song_id"
  end

  create_table "events", force: :cascade do |t|
    t.string "title", null: false
    t.text "description"
    t.datetime "start_time", null: false
    t.datetime "end_time", null: false
    t.bigint "location_id", null: false
    t.integer "status", default: 0
    t.bigint "user_id", null: false
    t.bigint "current_song_id"
    t.bigint "current_performer_id"
    t.integer "mode", default: 1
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
    t.bigint "user_id", null: false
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
    t.string "artist", null: false
    t.text "lyrics"
    t.text "chords"
    t.string "genre", null: false
    t.float "rating"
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
  end

  add_foreign_key "comment_moderations", "comments"
  add_foreign_key "comment_moderations", "event_participants", column: "moderator_id"
  add_foreign_key "comments", "events"
  add_foreign_key "comments", "users"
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
