class CartsController < ApplicationController
  before_action :authenticate_user!
  def show
    @cart = current_user.cart
    @cart_items = @cart.cart_items.includes(:lighthouse)
  end

end
