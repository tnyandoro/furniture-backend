class Cart < ApplicationRecord
  belongs_to :user
  has_many :line_items, dependent: :destroy  # Add this line

  def total_price
    line_items.sum(&:total_price)
  end

  def add_item(product_id, quantity = 1)
    item = line_items.find_or_initialize_by(product_id: product_id)
    item.quantity += quantity
    item.save!
  end
end