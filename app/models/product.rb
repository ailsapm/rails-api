class Product < ApplicationRecord
    #validate to make sure every product has a name
    validates :name, presence: true
    #validate to make sure every product has a price and that the price is >= 0
    validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }
  end
  
