class OrdersController < ApplicationController
  before_action :authenticate_user!
  before_action :set_order, only: [:show]  # Add show if needed

  def index
    orders = current_user.orders.order(created_at: :desc)
    render json: orders, include: [:line_items, { line_items: :product }]
  end

  def create
    cart = current_user.cart
    return render json: { error: 'Empty cart' }, status: :bad_request if cart.line_items.empty?

    @order = current_user.orders.build(order_params)
    @order.line_items = cart.line_items  # Clone items (or move: update each with order_id)
    cart.line_items.each { |li| li.update!(order: @order) }  # Move to order
    cart.destroy  # Clear cart post-checkout

    if @order.save
      # Stripe integration here: Create session with @order.line_items
      # e.g., session = Stripe::Checkout::Session.create(...)
      render json: { order: @order, stripe_session_id: session.id }, status: :created
    else
      render json: @order.errors, status: :unprocessable_entity
    end
  end

  private

  def set_order
    @order = current_user.orders.find(params[:id])
  end

  def order_params
    params.require(:order).permit(:status, :total)  # Total auto-calculated
  end
end