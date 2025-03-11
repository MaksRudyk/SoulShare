class CreateRatings < ActiveRecord::Migration[7.2]
  def change
    create_table :ratings do |t|
      t.references :user, null: false, foreign_key: true
      t.references :song, null: false, foreign_key: true
      t.integer :rating, null: false

      t.timestamps
    end

    add_index :ratings, [ :user_id, :song_id ], unique: true
  end
end
