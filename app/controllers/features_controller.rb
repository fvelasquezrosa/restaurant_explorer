class FeaturesController < ApplicationController
  def show
    @feature = Feature.find(params[:id])
    @restaurants = @feature.restaurants.order(:name).page(params[:page]).per(12)
  end
end