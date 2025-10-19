

module Api
  module V1  
    class OrdersController < ApplicationController
      before_action :authenticate_user!

      def index
        orders = current_user.orders.order(created_at: :desc)
        render json: orders, include: [:line_items, { line_items: :product }]
      end

      def create
        cart = current_user.cart
        if cart.nil? || cart.line_items.empty?
          return render json: { error: 'Empty cart' }, status: :bad_request
        end

        @order = current_user.orders.build(order_params)
        # Set initial total from cart to pass validation
        @order.total = cart.total_price
        @order.save!  # Save order first to get ID

        # Move items: Update each line item to link to saved order (triggers total recalc via callbacks)
        cart.line_items.each do |li|
          li.update!(order_id: @order.id)
        end

        # Reload order to get updated total from callbacks (if changed)
        @order.reload
        cart.destroy  # Safe now—cart empty

        render json: { order: @order }, status: :created
      end

      private

      def order_params
        params.require(:order).permit(:status)  # Total auto-calculated and set manually
      end
    end
  end
end