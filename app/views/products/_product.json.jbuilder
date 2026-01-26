json.extract! product, :id, :name, :description, :image_url, :price_gross, :vat_rate, :volume_ml, :abv, :ean, :stock, :product_category_id, :producer_id, :created_at, :updated_at
json.url product_url(product, format: :json)
