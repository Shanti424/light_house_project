class CartsController < ApplicationController
  before_action :authenticate_user!
  def show
    @cart = current_user.cart
    @cart_items = @cart.cart_items.includes(:lighthouse)
  end

  def payment
    @cart = current_user.cart
    @cart_items = @cart.cart_items.includes(:lighthouse)
    render :payment
  end
  

  def checkout
    @cart = current_user.cart
    @cart_items = @cart.cart_items.includes(:lighthouse)
  
    if @cart_items.empty?
      redirect_to cart_path, alert: "Your cart is empty."
      return
    end
  
    total_price = @cart_items.sum { |item| item.lighthouse.price * item.quantity }
  
    @order = current_user.orders.create!(total_price: total_price)
  
    @cart_items.each do |item|
      @order.order_items.create!(
        lighthouse: item.lighthouse,
        quantity: item.quantity
      )
      item.lighthouse.update!(sold: true)

    end
  
    @cart.cart_items.destroy_all
  
    redirect_to order_path(@order), notice: "Purchase completed successfully!"
  end
  

end
