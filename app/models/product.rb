class Product < ApplicationRecord
  belongs_to :product_category
  belongs_to :producer
  has_many :product_tags, dependent: :destroy
  has_many :tags, through: :product_tags

  has_many :order_items, dependent: :restrict_with_error
  has_many :orders, through: :order_items

end
