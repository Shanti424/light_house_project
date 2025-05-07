# frozen_string_literal: true

require 'test_helper'

class CartsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
  setup do
    @user = users(:one)
    @cart = Cart.create!(user: @user)
    @lighthouse = lighthouses(:one)
    sign_in @user
  end

  test 'should show cart' do
    get cart_path
    assert_response :success
    assert_select 'h1', 'Your Cart' # Adjust based on actual view
  end

  test 'should show payment page' do
    get payment_cart_path
    assert_response :success
    assert_select 'h1', 'Payment Information' # Adjust based on your view
  end

  test 'should not checkout if cart is empty' do
    post checkout_cart_path, params: {
      card_number:     '4242424242424242',
      expiration_date: '12/30',
      cvv:             '123'
    }
    assert_redirected_to cart_path
    assert_equal 'Your cart is empty.', flash[:alert]
  end

  test 'should not checkout with invalid card number' do
    @cart.cart_items.create!(lighthouse: @lighthouse, quantity: 1)
    post checkout_cart_path, params: {
      card_number:     '123456',
      expiration_date: '12/30',
      cvv:             '123'
    }
    assert_redirected_to cart_path
    assert_equal 'Invalid card number format.', flash[:alert]
  end

  test 'should not checkout with expired card' do
    @cart.cart_items.create!(lighthouse: @lighthouse, quantity: 1)
    post checkout_cart_path, params: {
      card_number:     '4242424242424242',
      expiration_date: '01/20', # Past date
      cvv:             '123'
    }
    assert_redirected_to cart_path
    assert_equal 'Card has expired.', flash[:alert]
  end

  test 'should not checkout with invalid cvv' do
    @cart.cart_items.create!(lighthouse: @lighthouse, quantity: 1)
    post checkout_cart_path, params: {
      card_number:     '4242424242424242',
      expiration_date: '12/30',
      cvv:             'abc'
    }
    assert_redirected_to cart_path
    assert_equal 'Invalid CVV.', flash[:alert]
  end

  test 'should successfully checkout with valid details' do
    @cart.cart_items.create!(lighthouse: @lighthouse, quantity: 1)
    post checkout_cart_path, params: {
      card_number:     '4242424242424242',
      expiration_date: '12/30',
      cvv:             '123'
    }
    assert_redirected_to order_path(Order.last)
    assert_equal 'Purchase completed successfully!', flash[:notice]
    assert_equal true, @lighthouse.reload.sold
    assert_equal 0, @cart.cart_items.count
  end
  test 'should not checkout with invalid expiration date format' do
    @user = users(:one)
    @cart = Cart.create!(user: @user)
    sign_in @user

    lighthouse = lighthouses(:one)
    CartItem.create!(cart: @cart, lighthouse: lighthouse, quantity: 1)

    post checkout_cart_path, params: {
      card_number:     '4242424242424242',
      expiration_date: '13/25', # Invalid month (13)
      cvv:             '123'
    }

    assert_redirected_to cart_path
    assert_equal 'Invalid expiration date format.', flash[:alert]
  end
end
