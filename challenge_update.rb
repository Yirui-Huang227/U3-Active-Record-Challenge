load 'ar.rb'

# one SQL statement using the more efficient update_all:
# Find all products with a stock quantity greater than 40.

update_stock_quantity = Product.where('stock_quantity > ?', 40)

# Add one to the stock quantity of each of these products and then save these changes to the database.

update_stock_quantity.update_all("stock_quantity = stock_quantity + 1")

