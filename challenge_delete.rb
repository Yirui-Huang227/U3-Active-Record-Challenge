load 'ar.rb'

# DELETING ROWS WITH ACTIVE RECORD

# Let's find a product in our products table.

delete_product = Product.where(:name => 'Test product.name 1').first

# In the above statement we have to call .first to get a single
# product object. Without the .first we will get a collection
# of objects. In this case it will likely be a collection of
# size 1.

puts delete_product.inspect

# Deleting the customer is as simple as calling .destroy

delete_product.destroy  unless delete_product.nil?

puts delete_product.inspect

# DANGER! The following commented command would delete *all* customers
# from the customers table.

# Customer.destroy_all