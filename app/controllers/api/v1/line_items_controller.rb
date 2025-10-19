module Api
  module V1  
    class LineItemsController < ApplicationController
      before_action :authenticate_user!
      before_action :set_container
      before_action :set_line_item, only: [:update, :destroy]

      def create
        @line_item = @container.line_items.build(line_item_params)
        @line_item.order_id = nil if @container.is_a?(Cart)  # Clear order for cart items
        if @line_item.save
          render json: @line_item, include: :product, status: :created
        else
          render json: @line_item.errors, status: :unprocessable_entity
        end
      end

      def update
        if @line_item.update(line_item_params)
          render json: @line_item, include: :product
        else
          render json: @line_item.errors, status: :unprocessable_entity
        end
      end

      def destroy
        @line_item.destroy
        head :no_content
      end

      private

      def set_container
        resource = params[:cart_id] ? Cart : Order
        @container = resource.find(params[:cart_id] || params[:order_id])
        head :not_found unless @container.user == current_user  # Security
      end

      def set_line_item
        @line_item = @container.line_items.find(params[:id])
      end

      def line_item_params
        params.require(:line_item).permit(:product_id, :quantity)
      end
    end
  end
end