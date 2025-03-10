class AddUniqueIndexToRatings < ActiveRecord::Migration[7.2]
  def change
    add_index :ratings, [ :user_id, :song_id ], unique: true
  end
end
