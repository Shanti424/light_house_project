# frozen_string_literal: true

# test/controllers/visit_controller_test.rb
require 'test_helper'

class VisitControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
  setup do
    @user = users(:one) # Make sure you have a user fixture or factory
    sign_in @user
    @lighthouse = lighthouses(:one) # Make sure you have a lighthouse fixture or factory
  end

  test 'should get declare' do
    get declare_visit_url(@lighthouse)
    assert_response :success
    assert_not_nil assigns(:visit)
  end
  test 'should create visit' do
    image = fixture_file_upload('app/assets/images/hunt.png', 'image/jpeg')

    assert_difference('Visit.count', 1) do
      post create_visit_url(@lighthouse), params: { visit: { remarks: 'Great lighthouse!', image: image } }
    end

    assert_redirected_to view_registered_url
    assert_equal 'Visit declared successfully!', flash[:notice]
  end

  test 'should not create visit with invalid data' do
    assert_no_difference('Visit.count') do
      post create_visit_url(@lighthouse), params: { visit: { remarks: '' } }
    end

    assert_redirected_to view_registered_path(@lighthouse.id)
    assert_equal 'Error declaring visit: Must provide remark and image', flash[:alert]
  end

  test 'should get leaderboard' do
    get leaderboard_url
    assert_response :success
    assert_not_nil assigns(:leaderboard)
  end

  test 'should get user_images' do
    get user_images_url(user_id: @user.id)
    assert_response :success
    assert_not_nil assigns(:images)
  end
end
