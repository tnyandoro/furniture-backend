class AddStockToProducts < ActiveRecord::Migration[8.0]
  def change
    rename_column :products, :image_url, :image
  end  
end
