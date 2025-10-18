class Order < ApplicationRecord
  belongs_to :user
  has_many :line_items, dependent: :destroy
  validates :status, presence: true, inclusion: { in: %w[pending processing shipped cancelled] }
  validates :total, presence: true, numericality: { greater_than: 0 }
  def total_price
    line_items.sum(&:total_price)
  end
  after_save :update_total, if: :line_items_changed?
  private
  def update_total
    update_column(:total, total_price)
  end
end