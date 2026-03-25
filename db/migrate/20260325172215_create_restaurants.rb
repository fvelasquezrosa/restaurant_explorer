class CreateRestaurants < ActiveRecord::Migration[7.2]
  def change
    create_table :restaurants do |t|
      t.string :name
      t.text :description
      t.string :address
      t.string :city
      t.string :phone
      t.string :website
      t.string :price_range
      t.decimal :rating
      t.references :category, null: false, foreign_key: true

      t.timestamps
    end
  end
end
