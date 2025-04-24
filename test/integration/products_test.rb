require "test_helper"

class ProductsTest < ActionDispatch::IntegrationTest
  setup do
    @valid_attributes = { name: "Test Product", description: "A product for testing", price: 9.99, available: true }
    @invalid_attributes = { name: "", price: -5 }

    @product = Product.create!(@valid_attributes)
  end

  test "lists all products" do
    get "/products"
    assert_response :success
    json = JSON.parse(@response.body)
    assert_kind_of Array, json
    assert_equal Product.count, json.length
  end

  test "shows a product" do
    get "/products/#{@product.id}"
    assert_response :success
    json = JSON.parse(@response.body)
    assert_equal @product.name, json["name"]
  end

  test "returns 404 for non-existent product" do
    get "/products/999999"
    assert_response :not_found
    json = JSON.parse(@response.body)
    assert_equal "Product not found", json["error"]
  end

  test "creates a product with valid data" do
    assert_difference("Product.count", 1) do
      post "/products", params: { product: @valid_attributes }
    end
    assert_response :created
    json = JSON.parse(@response.body)
    assert_equal "Test Product", json["name"]
  end

  test "fails to create a product with invalid data" do
    assert_no_difference("Product.count") do
      post "/products", params: { product: @invalid_attributes }
    end
    assert_response :unprocessable_entity
    json = JSON.parse(@response.body)
    assert_includes json["name"], "can't be blank"
    assert_includes json["price"], "must be greater than or equal to 0"
  end

  test "updates a product with valid data" do
    patch "/products/#{@product.id}", params: { product: { name: "Updated Product" } }
    assert_response :success
    @product.reload
    assert_equal "Updated Product", @product.name
  end

  test "fails to update a product with invalid data" do
    patch "/products/#{@product.id}", params: { product: @invalid_attributes }
    assert_response :unprocessable_entity
    json = JSON.parse(@response.body)
    assert_includes json["name"], "can't be blank"
  end

  test "deletes a product" do
    assert_difference("Product.count", -1) do
      delete "/products/#{@product.id}"
    end
    assert_response :no_content
  end

  test "returns 404 when deleting non-existent product" do
    delete "/products/999999"
    assert_response :not_found
    json = JSON.parse(@response.body)
    assert_equal "Product not found", json["error"]
  end
end
