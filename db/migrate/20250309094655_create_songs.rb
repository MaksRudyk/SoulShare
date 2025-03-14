class CreateSongs < ActiveRecord::Migration[7.2]
  def change
    create_table :songs do |t|
      t.string :title, null: false
      t.string :author, null: false
      t.text :lyrics
      t.text :chords
      t.string :genre, null: false
      t.float :rating, default: 0.0, null: false
      t.references :user, foreign_key: true
      t.string :user_name, null: false

      t.timestamps
    end
  end
end
