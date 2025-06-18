class CreateBooks < ActiveRecord::Migration[7.2]
  def change
    create_table :books do |t|
      t.string :book_name
      t.string :string

      t.timestamps
    end
  end
end
