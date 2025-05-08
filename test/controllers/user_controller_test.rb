# frozen_string_literal: true

require 'test_helper'

class UsersControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  def setup
    @user = users(:one)
    sign_in @user
  end

  test 'should get account page' do
    get account_path
    assert_response :success
    assert_template :account
  end

  test 'should get account edit page' do
    get account_edit_path
    assert_response :success
    assert_template :account_edit
  end

  test 'should update account with valid params' do
    put account_update_path, params: { user: {
      firstname:     'New',
      lastname:      'Name',
      email:         'new@example.com',
      date_of_birth: '1990-01-01',
      address:       '123 New Street'

    } }
    assert_redirected_to account_path
    @user.reload
    assert_equal 'New', @user.firstname
    assert_equal '123 New Street', @user.address
  end

  test 'should not update account with invalid params' do
    put account_update_path, params: {
      user: {
        email: 'invalid-email'
      }
    }
    assert_response :unprocessable_entity
    assert_template :account_edit
    assert_match 'Error updating profile', flash[:alert]
  end

  test 'should delete user account and associated data' do
    cart = Cart.create(user: @user)
    order = Order.create(user: @user, total_price: 10.0)
    wishlist_item = WishlistItem.create(user: @user, lighthouse: lighthouses(:one))

    assert_difference('User.count', -1) do
      delete account_delete_path
    end

    assert_redirected_to root_path
    assert_match 'Your account has been deleted.', flash[:notice]
  end

  test 'should delete user account when user has no cart' do
    # Make sure the user has no cart
    @user.cart&.destroy
  
    assert_difference('User.count', -1) do
      delete account_delete_path
    end
  
    assert_redirected_to root_path
    assert_match 'Your account has been deleted.', flash[:notice]
  end
end
