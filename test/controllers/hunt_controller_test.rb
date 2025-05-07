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

    lighthouse = @user.lighthouses.where(registered_for_hunt: false).first
    assert_not lighthouse.registered_for_hunt

    post register_url, params: { lighthouse_id: lighthouse.id }
    assert_redirected_to register_path

    lighthouse.reload
    assert lighthouse.registered_for_hunt
  end

  test 'should view registered lighthouses' do
    get view_registered_url
    assert_response :success
    assert_not_nil assigns(:registered_lighthouses)
  end
end
