class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product

  validates :quantity, numericality: { only_integer: true, greater_than: 0 }

  before_validation :set_prices_from_product
  after_save :recalc_order_total
  after_destroy :recalc_order_total

  private

  def set_prices_from_product
    return unless product
    self.unit_price_gross = product.price_gross
    self.line_total_gross = quantity.to_i * unit_price_gross.to_d
  end

  def recalc_order_total
    order.update!(total_gross: order.order_items.sum(:line_total_gross))
  end
end
