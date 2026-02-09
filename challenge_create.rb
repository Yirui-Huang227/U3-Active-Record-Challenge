load 'ar.rb'

# CREATING WITH ACTIVE RECORD

# Method One: Create a Product in "object space".

new_product = Product.new

# Set the required properties.

new_product.name  = "Test product.name 1"
new_product.description = "10 boxes x 30 bags"
new_product.price  = 10
new_product.stock_quantity  = 20

# Calling save on the object will persist it to the products table.

new_product.save

# We can call inspect on any object to inspect its internals.

puts new_product.inspect


# Method Two: Create an Product in "object space"

# This time we set the required properties as key/value arguments of the new method.

test2 = Product.new( name:  "Test product.name 2",
                     description: "24 - 12 oz bottles",
                     price:  19,
                     stock_quantity: 20 )

# Like the previous example we need to call save to persist the object
# to the products table.

test2.save

# Method Three: Create the object and persist it all at once.

test3 = Product.create( name:  "Test product.name 3",
                        description: "12 - 550 ml bottles",
                        price:  10,
                        stock_quantity: 13 )

# Let's test the validations we added to the models/product.rb file:
# validates_presence_of :name, :email, :city

test4 = Product.new( name: "Test product.name 4" ) # Purposefully missing the description, price and tock_quantity.

# Save will return false if any of our validations fail.
if (test4.save)
  puts "Test4 was saved to the database products table."
  puts test4.inspect
else
  puts "There was an error saving test4 to the database."

  # We can loop through all the validation errors.
  test4.errors.messages.each do |column, errors|
    errors.each do |error|
      puts "The #{column} property #{error}."
    end
  end
end