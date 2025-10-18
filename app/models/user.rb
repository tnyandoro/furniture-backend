class Order < ApplicationRecord
    belongs_to :user
    has_many :line_items, dependent: :destroy
  
    validates :status, presence: true, inclusion: { in: %w[pending processing shipped cancelled] }
    validates :total, presence: true, numericality: { greater_than: 0 }
  
    # Efficient total calculation (single query, no N+1)
    def calculate_total
      line_items.joins(:product).sum('products.price * line_items.quantity')
    end
  
    # Set initial total on create (e.g., from cart during checkout)
    before_validation :set_total, on: :create
  
    private
  
    def set_total
      self.total = calculate_total
    end
  end