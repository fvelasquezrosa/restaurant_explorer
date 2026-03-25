class CategoriesController < ApplicationController
  def show
    @category = Category.find(params[:id])
    @restaurants = @category.restaurants.order(:name).page(params[:page]).per(12)
  end
end