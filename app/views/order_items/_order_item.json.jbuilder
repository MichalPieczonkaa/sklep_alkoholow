json.extract! order_item, :id, :order_id, :product_id, :quantity, :unit_price_gross, :line_total_gross, :created_at, :updated_at
json.url order_item_url(order_item, format: :json)
