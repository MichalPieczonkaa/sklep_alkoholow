class CreateOrders < ActiveRecord::Migration[8.0]
  def change
    create_table :orders do |t|
      t.references :customer, null: false, foreign_key: true
      t.string :status
      t.datetime :placed_at
      t.decimal :total_gross, precision: 10, scale: 2

      t.timestamps
    end
  end
end
