class PagesController < ApplicationController
  def home
    @restaurant_count = Restaurant.count
    @category_count = Category.count
    @feature_count = Feature.count
  end

  def about
  end
end