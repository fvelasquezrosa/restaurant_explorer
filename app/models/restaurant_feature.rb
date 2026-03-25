class RestaurantFeature < ApplicationRecord
  belongs_to :restaurant
  belongs_to :feature

  validates :restaurant_id, presence: true
  validates :feature_id, presence: true
  validates :feature_id, uniqueness: { scope: :restaurant_id }
end