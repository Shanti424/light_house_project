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
  
    # Simulate reading payment fields (assuming they’re passed in the params)
    card_number = params[:card_number].to_s.gsub(/\s+/, "")
    expiration_date = params[:expiration_date].to_s
    cvv = params[:cvv].to_s
  
    # Basic validations
    unless card_number.match?(/\A\d{16}\z/)
      redirect_to cart_path, alert: "Invalid card number format."
      return
    end
  
    unless expiration_date.match?(/\A(0[1-9]|1[0-2])\/\d{2}\z/)
      redirect_to cart_path, alert: "Invalid expiration date format."
      return
    end
  
    month, year_suffix = expiration_date.split("/").map(&:to_i)
    year = 2000 + year_suffix
    expiration = Date.new(year, month, 1).end_of_month
    if expiration < Date.today
      redirect_to cart_path, alert: "Card has expired."
      return
    end
  
    unless cvv.match?(/\A\d{3}\z/)
      redirect_to cart_path, alert: "Invalid CVV."
      return
    end
  
    # Process Order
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
