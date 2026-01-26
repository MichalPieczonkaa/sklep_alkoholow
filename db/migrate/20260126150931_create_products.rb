class CreateProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :products do |t|
      t.string :name
      t.text :description
      t.string :image_url
      t.decimal :price_gross, precision: 10, scale: 2
      t.decimal :vat_rate, precision: 5, scale: 2
      t.integer :volume_ml
      t.decimal :abv, precision: 5, scale: 2
      t.string :ean
      t.integer :stock
      t.references :product_category, null: false, foreign_key: true
      t.references :producer, null: false, foreign_key: true

      t.timestamps
    end
  end
end
