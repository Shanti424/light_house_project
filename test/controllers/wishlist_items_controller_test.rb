# frozen_string_literal: true

require 'test_helper'

class WishlistItemsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
  # Set up a user and a lighthouse for testing purposes
  def setup
    @user = users(:one) # Assume you have a user fixture
    @lighthouse = lighthouses(:one) # Assume you have a lighthouse fixture
    sign_in @user # Sign in the user before each test (Devise helper method)
  end

  test 'should add lighthouse to wishlist' do
    assert_difference('@user.wishlisted_lighthouses.count', 1) do
      post wishlist_items_path, params: { lighthouse_id: @lighthouse.id }
    end
    assert_redirected_to home_path
    assert_equal 'Added to Wishlist', flash[:notice]
  end

  test 'should not add the same lighthouse to wishlist' do
    @user.wishlisted_lighthouses << @lighthouse
    assert_no_difference('@user.wishlisted_lighthouses.count') do
      post wishlist_items_path, params: { lighthouse_id: @lighthouse.id }
    end
    assert_redirected_to home_path
    assert_equal 'Added to Wishlist', flash[:notice]
  end

  test 'should show wishlisted lighthouses' do
    @user.wishlisted_lighthouses << @lighthouse
    get wishlist_path
    assert_response :success
    assert_select 'h1', 'My Wishlist'
    assert_select 'div.card', count: 1
  end

  test 'should remove lighthouse from wishlist' do
    wishlist_item = @user.wishlist_items.create(lighthouse_id: @lighthouse.id)
    assert_difference('@user.wishlisted_lighthouses.count', -1) do
      delete wishlist_item_path(@lighthouse.id)
    end
    assert_redirected_to wishlist_url
    assert_equal 'Removed from wishlist.', flash[:notice]
  end

  test 'should show alert if item not found in wishlist' do
    delete wishlist_item_path(id: 999) # A non-existing item id
    assert_redirected_to wishlist_path
    assert_equal 'Item not found in wishlist.', flash[:alert]
  end
end
