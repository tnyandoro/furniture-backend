module Api
  module V1  
    class CartsController < ApplicationController
      before_action :authenticate_user!
      before_action :set_cart, only: [:show, :update, :destroy]

      def index
        carts = current_user.carts  # If multiple; usually one active
        render json: carts, include: [:line_items, { line_items: :product }]
      end

      def show
        render json: @cart, include: [:line_items, { line_items: :product }]
      end

      def create
        @cart = current_user.create_cart!
        render json: @cart, status: :created
      end

      def update
        if @cart.update(cart_params)
          render json: @cart
        else
          render json: @cart.errors, status: :unprocessable_entity
        end
      end

      def destroy
        @cart.destroy
        head :no_content
      end

      private

      def set_cart
        @cart = current_user.cart  # Assume one active
      end

      def cart_params
        params.require(:cart).permit()  # No params needed yet
      end
    end
  end
end    