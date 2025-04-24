require "test_helper"

class ProductTest < ActiveSupport::TestCase

  #test to make sure a product cannot be saved without a name
  test "should not save product without name" do
    product = Product.new(price: 10.0)
    assert_not product.save, "Saved the product without a name"
  end

  #test to make sure a product cannot be saved with a negative price value
  test "should not save product with negative price" do
    product = Product.new(name: "Bad Price", price: -5.0)
    assert_not product.save, "Saved the product with a negative price"
  end

  #test to make sure a product can be saved when it satisfies validation requirements
  test "should save valid product" do
    product = Product.new(name: "Valid", price: 10.0)
    assert product.save, "Couldn't save a valid product"
  end

  #test to make sure a product cannot be saved without a name
  test "should not save product with blank name" do
    product = Product.new(name: "   ", price: 10.0)
    assert_not product.save, "Saved the product with a blank name"
  end

  #test to make sure a product cannot be saved with nil price
  test "should not save product with nil price" do
    product = Product.new(name: "No Price", price: nil)
    assert_not product.save, "Saved the product with nil price"
  end

end
