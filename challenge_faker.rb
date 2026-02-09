load 'ar.rb'
require 'faker'

puts "Seeding categories and products..."
# In a loop user Faker to generate 10 new categories.
10.times do
  # Create a category
  category = Category.create(
    name: Faker::Commerce.department(max: 1, fixed_amount: true),
    description: Faker::Lorem.sentence(word_count: 10)
  )

  # Create 10 products for this category
  10.times do
    Product.create(
      name: Faker::Commerce.product_name,
      description: Faker::Lorem.sentence(word_count: 10),
      price: Faker::Commerce.price(range: 5.0..200.0),
      stock_quantity: Faker::Number.between(from: 1, to: 100),
      category_id: category.id
    )
  end
end