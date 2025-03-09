class CreateLocations < ActiveRecord::Migration[7.2]
  def change
    create_table :locations do |t|
      t.string :name, null: false
      t.text :address, null: false
      t.string :city, null: false
      t.string :country, null: false
      t.decimal :lat, precision: 9, scale: 6, null: false
      t.decimal :lng, precision: 9, scale: 6, null: false

      t.timestamps
    end
  end
end
