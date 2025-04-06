class RenameRatingColumnToScore < ActiveRecord::Migration[7.2]
  def change
    rename_column :ratings, :rating, :score
  end
end
