require_relative 'ar'

# Find all the categories in the database
# Display all category names and their associated products
categories = Category.includes(:products)

categories.each do |category|
  puts "Category: #{category.name}"
  puts "-" * 40

  category.products.each do |product|
    puts product.name
  end

  puts "\n"
end