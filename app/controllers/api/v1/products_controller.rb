module Api
  module V1   
    class ProductsController < ApplicationController
      # before_action :authenticate_user!, except: [:index, :show]  # Uncomment for admin-only CRUD

      before_action :set_product, only: [:show, :update, :destroy]

      # GET /products
      def index
        @products = Product.in_stock  # Uses your scope; or Product.all for all
        render json: @products
      end

      # GET /products/:id
      def show
        render json: @product
      end

      # POST /products
      def create
        @product = Product.new(product_params)

        if @product.save
          render json: @product, status: :created
        else
          render json: { errors: @product.errors }, status: :unprocessable_entity
        end
      end

      # PATCH/PUT /products/:id
      def update
        if @product.update(product_params)
          render json: @product
        else
          render json: { errors: @product.errors }, status: :unprocessable_entity
        end
      end

      # DELETE /products/:id
      def destroy
        @product.destroy
        head :no_content
      end

      private

      def set_product
        @product = Product.find(params[:id])
      end

      def product_params
        params.require(:product).permit(:name, :description, :price, :stock, :image)
      end
    end
  end
end