class CreateRestaurantFeatures < ActiveRecord::Migration[7.2]
  def change
    create_table :restaurant_features do |t|
      t.references :restaurant, null: false, foreign_key: true
      t.references :feature, null: false, foreign_key: true

      t.timestamps
    end
  end
end
