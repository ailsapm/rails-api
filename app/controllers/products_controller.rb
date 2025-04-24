class ProductsController < ApplicationController

    # run set_product method before show, update, and destroy actions only
    before_action :set_product, only: [:show, :update, :destroy]
  
    # GET /products - return list of all products in JSON format
    def index
      render json: Product.all
    end
  
    # GET /products/:id  - return single product found by ID
    def show
      render json: @product
    end
  
    # POST /products  - create new product with parameters provided
    def create
      product = Product.new(product_params)
       #if saved successfully, return product w/ status 201 (created)
      if product.save
        render json: product, status: :created
      else
        #if entry fails validation, return the errors with status 422 (unprocessable entity)
        render json: product.errors, status: :unprocessable_entity
      end
    end
  
    # PUT/PATCH /products/:id   - update an existing product with new data
    def update
      if @product.update(product_params)
        #if update is successful, return updated product
        render json: @product
      else
        #if validation fails, return the errors
        render json: @product.errors, status: :unprocessable_entity
      end
    end
  
    # DELETE /products/:id - delete the product
    def destroy
      @product.destroy
      #return HTTP 204 no Content when successfully deleted
      head :no_content
    end
  
    #anything below here is private, only accessed within ProductsController or subclasses
    #using it for the set_product method which should be run before show, update and destroy
    private

    #find product by ID, set it to @product, if not found, return an error message
    #so before you try to show, update or destroy this method will check that the product actually exists in
    #the database, thus avoiding system crashes or errors, if no product exists it just returns Product not found 
    #and doesn't proceed to execute show/update/destroy
    def set_product

      #@product will store the product object if it exists
      @product = Product.find_by(id: params[:id])
      #if it doesn't exist, @product will be nil and an error message returned
      render json: { error: "Product not found" }, status: :not_found unless @product
    end
  
    #strong parameters - only allow specific fields to be passed to the model
    def product_params
      params.require(:product).permit(:name, :description, :price, :available)
    end
  end
  