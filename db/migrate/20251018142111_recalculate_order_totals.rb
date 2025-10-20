class RecalculateOrderTotals < ActiveRecord::Migration[8.0]
  def up
    Order.find_each do |order|
      order.update_column(:total, order.calculate_total)
    end
  end
end