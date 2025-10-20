# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Furniture products with stock
Product.create!([
  { name: 'Velvet Chesterfield Sofa', price: 599.99, stock: 6, image: 'https://example.com/chesterfield-sofa.jpg', description: 'Classic button-tufted velvet sofa for cozy lounging.' },
  { name: 'Mid-Century Oak Sideboard', price: 399.99, stock: 4, image: 'https://example.com/oak-sideboard.jpg', description: 'Sleek oak storage with brass accents for modern dining.' },
  { name: 'Ergonomic Leather Armchair', price: 299.99, stock: 10, image: 'https://example.com/leather-armchair.jpg', description: 'Adjustable leather chair with lumbar support for office or reading nook.' },
  { name: 'Rustic Pine Coffee Table', price: 179.99, stock: 8, image: 'https://example.com/pine-coffee-table.jpg', description: 'Handcrafted pine table with live edge for boho vibes.' },
  { name: 'Scandinavian Floor Lamp', price: 149.99, stock: 0, image: 'https://example.com/scandi-lamp.jpg', description: 'Minimalist arched lamp with adjustable shade for ambient lighting.' }  # Out of stock for testing
])

puts "Seeded #{Product.count} products!"