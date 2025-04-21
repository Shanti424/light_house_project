class CartItemsController < ApplicationController
  before_action :authenticate_user!

  def create
    cart = current_user.cart
    lighthouse = Lighthouse.find(params[:lighthouse_id])
    item = cart.cart_items.find_or_initialize_by(lighthouse: lighthouse)
    item.quantity = (item.quantity || 0) + 1
    item.save
    redirect_to lighthouse_path(lighthouse), notice: "Added to cart"
  end

  def destroy
    item = current_user.cart.cart_items.find(params[:id])
    item.destroy
    redirect_to cart_path, notice: "Item removed"
  end
end
