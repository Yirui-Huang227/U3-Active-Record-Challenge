require_relative 'ar.rb'

number_of_products = Product.count

puts "There are #{number_of_products} in the products table."

# Use the Product class to find (any) product from the database.
first_product = Product.first
puts "The name of the first product is #{first_product[:name]}."

# Inspect the Product object you have retrieved.
# In a comment within your product.rb file, record all the columns that exist in the products table.
# puts Product.column_names
# All the columns: id, name, description, price, stock_quantity, category_id, created_at, updated_at

# Based on the columns you find, can you determine if the products table has
# an association with any other tables? If so, what table?
# A product has a many to one relationship with a category.
# The products table has a category_id foreign key.
# In other words, a product belongs to a category.

# Product.reflect_on_all_associations.each do |assoc|
#   puts "#{assoc.macro} :#{assoc.name}"
# end
# assoc = Product.reflect_on_association(:category)
# puts assoc.foreign_key
# puts assoc.class_name

# Use ActiveRecord to find and print out:
# Total number of products
puts "There are #{number_of_products} in the products table."

# The names of all products above $10 with names that begin with the letter C.
products_above_10_with_names_begin_C = Product.where('price > 10 AND name LIKE "C%"')
puts "Following are the names of all products above $10 with names that begin with the letter C."
products_above_10_with_names_begin_C.each { |c| puts c.name }

# Total number of products with a low stock quantity. (Low is defined as less than 5 in stock.)
puts "There are #{Product.where('stock_quantity < ?', 5).count} products with a low stock quantity."

# WORKING WITH ACTIVE RECORD ASSOCIATIONS

# Find the name of the category associated with one of the products you have found.
# Find a product we know exists by primary key.

chai = Product.find(155)

# We can find this products province. Internally, Active Record
# will look at the product's province_id foreign key and
# serach the provinces table for us!

chai_category = chai.category

puts "My product #{chai.name} belongs to the category #{chai_category.name}."

puts chai_category.name

# Find a specific category and use it to build and persist a new product associated with this category.
# Method One. Create the product without a category.

new_product = Product.new( name:  "Test product.name 5",
                           description: "24 - 12 oz bottles",
                           price:  19,
                           stock_quantity: 20 )

# Assign an existing Category object to the product.
# This will automatically set the product's category_id
# foreign key.
beverages = Category.where(:name => 'Beverages').first

new_product.category = beverages

new_product.save

puts new_product.inspect

# Find a specific category and then use it to locate all the the associated products over a certain price.

condiments = Category.where(:name => 'Condiments').first

products_price_over_20 = condiments.products.where('price > ?', 20)

puts "Expensive products in Condiments:"
products_price_over_20.each do |p|
  puts "The price of #{p.name} is $#{p.price}."
end
