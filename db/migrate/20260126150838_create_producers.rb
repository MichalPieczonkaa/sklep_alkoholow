class CreateProducers < ActiveRecord::Migration[8.0]
  def change
    create_table :producers do |t|
      t.string :name
      t.string :country
      t.string :website

      t.timestamps
    end
  end
end
