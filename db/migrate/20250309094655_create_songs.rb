class CreateSongs < ActiveRecord::Migration[7.2]
  def change
    create_table :songs do |t|
      t.string :title
      t.string :artist
      t.text :lyrics
      t.text :chords
      t.string :genre
      t.float :rating
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
