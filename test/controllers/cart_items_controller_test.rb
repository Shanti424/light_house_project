# frozen_string_literal: true

require 'test_helper'

class CartItemsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  def setup
    @user = users(:one)
    sign_in @user
    @cart = Cart.find_or_create_by(user: @user)
    @lighthouse = lighthouses(:one)
  end

  test 'should create cart item and redirect to home' do
    assert_difference 'CartItem.count', 1 do
      post cart_items_path, params: { lighthouse_id: @lighthouse.id }
    end
    assert_redirected_to home_path(@lighthouse)
    assert_equal 'Added to cart', flash[:notice]
  end

  test 'should increase quantity if item already in cart' do
    CartItem.create!(cart: @cart, lighthouse: @lighthouse, quantity: 1)

    assert_no_difference 'CartItem.count' do
      post cart_items_path, params: { lighthouse_id: @lighthouse.id }
    end

    item = @cart.cart_items.find_by(lighthouse: @lighthouse)
    assert_equal 2, item.quantity
    assert_redirected_to home_path(@lighthouse)
  end

  test 'should destroy cart item' do
    item = CartItem.create!(cart: @cart, lighthouse: @lighthouse, quantity: 1)

    assert_difference 'CartItem.count', -1 do
      delete cart_item_path(item)
    end

    assert_redirected_to cart_path
    assert_equal 'Item removed', flash[:notice]
  end
end
