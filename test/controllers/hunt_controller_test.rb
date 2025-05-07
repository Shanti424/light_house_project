# frozen_string_literal: true

# test/controllers/hunt_controller_test.rb
require 'test_helper'

class HuntControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
  setup do
    @user = users(:one) # Make sure you have a user fixture or factory
    sign_in @user
    @lighthouse = lighthouses(:alpha) # Make sure you have a lighthouse fixture or factory
  end

  test 'should get index' do
    get hunt_url
    assert_response :success
  end

  test 'should get register_lighthouse' do
    get register_hunt_url
    assert_response :success
    assert_not_nil assigns(:lighthouses)
  end
  test 'should register lighthouse' do
    @user = users(:one)
    sign_in @user

    lighthouse = lighthouses(:one) # Or create one dynamically
    order = Order.create!(user: @user)
    OrderItem.create!(order: order, lighthouse: lighthouse)

    lighthouse.update!(registered_for_hunt: false)
    assert_not lighthouse.registered_for_hunt

    post register_url, params: { lighthouse_id: lighthouse.id }
    assert_redirected_to register_path

    lighthouse.reload
    assert lighthouse.registered_for_hunt
  end
  test 'should not register lighthouse if not purchased' do
    @user = users(:one)
    sign_in @user

    # Get a lighthouse not purchased by the user
    lighthouse2 = lighthouses(:beta)

    # Ensure there's no purchase for this lighthouse by this user
    assert_not lighthouse2.order_items.joins(:order).where(orders: { user_id: @user.id }).exists?

    post register_url, params: { lighthouse_id: lighthouse2.id }
    assert_redirected_to register_path
    assert_equal "You can only register lighthouses you've purchased.", flash[:alert]

    lighthouse2.reload
    assert_not lighthouse2.registered_for_hunt
  end

  test 'should view registered lighthouses' do
    get view_registered_url
    assert_response :success
    assert_not_nil assigns(:registered_lighthouses)
  end
end
