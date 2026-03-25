require "csv"
require "faker"

puts "Clearing existing data..."
RestaurantFeature.destroy_all
Restaurant.destroy_all
Feature.destroy_all
Category.destroy_all

puts "Loading categories..."
CSV.foreach(Rails.root.join("db/data/categories.csv"), headers: true) do |row|
  Category.create!(
    name: row["name"],
    description: row["description"]
  )
end

puts "Loading features..."
CSV.foreach(Rails.root.join("db/data/features.csv"), headers: true) do |row|
  Feature.create!(
    name: row["name"]
  )
end

puts "Creating restaurants..."
categories = Category.all
features = Feature.all

220.times do
  restaurant = Restaurant.create!(
    name: Faker::Restaurant.unique.name,
    description: Faker::Restaurant.description,
    address: Faker::Address.street_address,
    city: "Winnipeg",
    phone: Faker::PhoneNumber.cell_phone_in_e164,
    website: Faker::Internet.url,
    price_range: ["$", "$$", "$$$"].sample,
    rating: rand(3.0..5.0).round(1),
    category: categories.sample
  )

  features.sample(rand(2..4)).each do |feature|
    RestaurantFeature.create!(
      restaurant: restaurant,
      feature: feature
    )
  end
end

puts "Done!"
puts "Categories: #{Category.count}"
puts "Features: #{Feature.count}"
puts "Restaurants: #{Restaurant.count}"
puts "RestaurantFeatures: #{RestaurantFeature.count}"
puts "Total rows: #{Category.count + Feature.count + Restaurant.count + RestaurantFeature.count}"