#I started working on this and then realised Capybara was really only useful for system testing 
#rails frontends, so I switched to Cypress to test the REACT frontend, but am leaving this here 
#for posterity. 
#load the base class for system tests
require "application_system_test_case"

#define a test suite for product-related UI features
class ProductsTest < ApplicationSystemTestCase
  #test to simulates a user creating a new product through the UI
  test "user creates a new product" do
    visit new_product_path   #navigate to the 'New Product' form
    #fill in the form fields
    fill_in "Name", with: "Capybara Product"
    fill_in "Description", with: "Made with Cabybara"
    fill_in "Price", with: "15.99"
    check "Available"
    click_on "Create Product"

    #assert that the product details appear on the page
    assert_text "Capybara Product"
    assert_text "15.99"
  end

  #test that a product appears on the product index page
  test "user sees list of products" do
    Product.create!(name: "Visible Product", description: "Shown on index", price: 12.34)

    visit products_path
    #assert that the product's name is visible
    assert_text "Visible Product"
  end
end
