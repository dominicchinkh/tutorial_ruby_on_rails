class ProductsController < ApplicationController

  # In Ruby, %i[ ... ] is a symbol array literal - shorthand for creating an array of 
  # symbols without typing colons or commas
  #     %i[ show edit update destroy ]
  #     => [:show, :edit, :update, :destroy ]

  before_action :set_product, only: %i[ show edit update destroy ]

  def index
    @products = Product.all
  end

  def show
  end

  def new
    @product = Product.new
  end

  def create
    @product = Product.new(product_params)

    if @product.save
      redirect_to @product

    else

      # Re-render the app/views/products/new.html.erb template (keeping the @product
      # instance and its validation errors in memory) while responding with HTTP status 
      # 422 Unprocessable Entity

      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @product.update(product_params)
      redirect_to @product
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @product.destroy
    redirect_to products_path
  end
  
  private
    def set_product
      @product = Product.find(params[:id])
    end

    def product_params

      # Inspect the params and ensure there is a key named :product with an array of 
      # parameters as the value. The only permitted parameters for products is :name 
      # and Rails will ignore any other parameters

      params.expect(product: [ :name ])
    end

end
