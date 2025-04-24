class CreateProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :products do |t|
      t.string  :name, null: false  # adding in that product name must be present (cannot be null)
      t.text    :description
      t.decimal :price, precision: 10, scale: 2, null: false  # adding in that price can be up to 8 digits before decimal point and 2 after
      t.boolean :available, default: true   # adding in the project brief requirement that the available 
                                            # attribute defaults to true when creating a new product
      
      t.timestamps
    end
  end
end
