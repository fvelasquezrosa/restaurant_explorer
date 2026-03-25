class Feature < ApplicationRecord
  has_many :restaurant_features, dependent: :destroy
  has_many :restaurants, through: :restaurant_features

  validates :name, presence: true, uniqueness: true
end