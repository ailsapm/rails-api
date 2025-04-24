#loads the Rails test helper which sets up the test environment
require "test_helper"

#define a test case for the ProductsController using rails' integration testing
class ProductsControllerTest < ActionDispatch::IntegrationTest
  # Runs before each test — sets up a sample product using fixtures (from test/fixtures/products.yml)
  setup do
    @product = products(:one) #uses fixture named one
  end

  #test - GET /products returns a successful response (HTTP 200)
  test "should get index" do
    get products_url, as: :json
    assert_response :success
  end

  #test - POST /products creates a new product
  test "should create product" do
    assert_difference('Product.count') do
      post products_url, params: {
        product: { name: "New", price: 12.50, description: "Test product", available: true }
      }, as: :json
    end
    #asserts that the response status is created
    assert_response :created
  end

  #test - GET /products/:id returns a single product
  test "should show product" do
    get product_url(@product), as: :json
    assert_response :success
  end

  #test - PATCH /products/:id updates an existing product
  test "should update product" do
    patch product_url(@product), params: {
      product: { name: "Updated name" }
    }, as: :json
    assert_response :success
  end

  #test - DELETE /products/:id deletes the product
  test "should destroy product" do
    assert_difference('Product.count', -1) do
      delete product_url(@product), as: :json
    end
    # Asserts that the response status is No Content
    assert_response :no_content
  end
end
