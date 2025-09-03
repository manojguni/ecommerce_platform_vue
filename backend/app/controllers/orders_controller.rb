class OrdersController < ApplicationController
  def index
    @orders = current_user.orders.order(created_at: :desc)
    render json: @orders, each_serializer: OrderSerializer
  end
  
  def show
    @order = current_user.orders.find(params[:id])
    render json: @order, serializer: OrderSerializer
  end
  
  def create
    ActiveRecord::Base.transaction do
      # Create order from cart
      @order = current_user.orders.build(order_params)
      @order.stripe_payment_intent_id = create_stripe_payment_intent
      
      if @order.save
        # Convert cart items to order items
        current_user.cart_items.each do |cart_item|
          order_item = @order.order_items.build(
            product: cart_item.product,
            quantity: cart_item.quantity,
            unit_price: cart_item.product.price
          )
          order_item.save!
          
          # Reduce stock
          cart_item.product.reduce_stock(cart_item.quantity)
        end
        
        # Clear cart
        current_user.cart_items.destroy_all
        
        render json: @order, serializer: OrderSerializer, status: :created
      else
        render json: { errors: @order.errors.full_messages }, status: :unprocessable_entity
      end
    end
  rescue Stripe::StripeError => e
    render json: { error: e.message }, status: :unprocessable_entity
  end
  
  def cancel
    @order = current_user.orders.find(params[:id])
    
    if @order.cancel!
      render json: @order, serializer: OrderSerializer
    else
      render json: { error: 'Cannot cancel this order' }, status: :unprocessable_entity
    end
  end
  
  private
  
  def order_params
    params.permit(:shipping_address, :billing_address)
  end
  
  def create_stripe_payment_intent
    Stripe.api_key = ENV['STRIPE_SECRET_KEY']
    
    # Calculate total from cart
    total = current_user.cart_items.sum { |item| item.product.price_cents * item.quantity }
    
    payment_intent = Stripe::PaymentIntent.create(
      amount: total,
      currency: 'usd',
      metadata: { user_id: current_user.id }
    )
    
    payment_intent.id
  end
end
