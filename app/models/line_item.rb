class LineItem < ApplicationRecord
  belongs_to :product
  belongs_to :cart
  belongs_to :order, optional: true

  validates :quantity, presence: true, numericality: { greater_than: 0 }

  def total_price
    product.price * quantity
  end

  # Update order total after line item changes (if part of an order)
  after_save :update_order_total, if: -> { order_id? }
  after_destroy :update_order_total, if: -> { order_id? }

  private

  def update_order_total
    order.update_column(:total, order.calculate_total)
  end
end