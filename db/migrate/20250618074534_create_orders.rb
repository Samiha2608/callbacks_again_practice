class CreateOrders < ActiveRecord::Migration[7.2]
  def change
    create_table :orders do |t|
      t.string :name
      t.integer :price
      t.string :card_number

      t.timestamps
    end
  end
end
