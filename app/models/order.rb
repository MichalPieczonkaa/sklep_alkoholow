class Order < ApplicationRecord
  belongs_to :customer

  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items

  STATUSES = [
    "Nowe",
    "W trakcie realizacji",
    "Zrealizowane",
    "Anulowane"
  ].freeze

  validates :status, inclusion: { in: STATUSES }, allow_blank: true
end
