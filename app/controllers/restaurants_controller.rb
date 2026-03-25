class RestaurantsController < ApplicationController
  def index
    @categories = Category.order(:name)
    @restaurants = Restaurant.includes(:category, :features).order(:name)

    if params[:search].present?
      search_term = "%#{params[:search]}%"
      @restaurants = @restaurants.where(
        "restaurants.name LIKE ? OR restaurants.description LIKE ? OR restaurants.address LIKE ?",
        search_term, search_term, search_term
      )
    end

    if params[:category_id].present?
      @restaurants = @restaurants.where(category_id: params[:category_id])
    end

    @restaurants = @restaurants.page(params[:page]).per(12)
  end

  def show
    @restaurant = Restaurant.find(params[:id])
  end
end