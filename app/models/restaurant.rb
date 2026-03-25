class Restaurant < ApplicationRecord
  belongs_to :category
  has_many :restaurant_features, dependent: :destroy
  has_many :features, through: :restaurant_features

  validates :name, presence: true
  validates :description, presence: true
  validates :address, presence: true
  validates :city, presence: true
  validates :rating, presence: true, numericality: true
end
