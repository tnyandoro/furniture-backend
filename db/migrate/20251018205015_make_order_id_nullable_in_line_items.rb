class MakeOrderIdNullableInLineItems < ActiveRecord::Migration[8.0]
  def change
    change_column_null :line_items, :order_id, true
  end
end
