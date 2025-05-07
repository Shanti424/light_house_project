# frozen_string_literal: true

require 'test_helper'

class ReviewsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
  setup do
    @user = users(:one) # Make sure you have users fixtures or create a user dynamically
    @lighthouse = lighthouses(:one) # Make sure you have lighthouse fixtures or create a lighthouse dynamically
    sign_in @user # Use Devise helper to sign in a user
  end

  test 'should get new' do
    get new_lighthouse_review_url(@lighthouse)
    assert_response :success
    assert_select 'h2', "Write a Review for #{@lighthouse.name}"
  end

  test 'should create review' do
    assert_difference('Review.count', 1) do
      post lighthouse_reviews_url(@lighthouse), params: { review: { content: 'Great lighthouse!', rating: 5 } }
    end
    assert_redirected_to orders_path(@lighthouse)
    follow_redirect!
    assert_match 'Review submitted!', response.body
  end

  test 'should not create review with invalid data' do
    assert_no_difference('Review.count') do
      post lighthouse_reviews_url(@lighthouse), params: { review: { content: '', rating: 6 } }
    end
    assert_response :unprocessable_entity
  end

  test 'should destroy review' do
    @review = @lighthouse.reviews.create(content: 'Nice place!', rating: 4, user: @user)
    assert_difference('Review.count', -1) do
      delete lighthouse_review_url(@lighthouse, @review)
    end
    assert_redirected_to order_path(@lighthouse)
    follow_redirect!
    assert_match 'Review deleted.', response.body
  end

  test 'should not destroy review if not owner' do
    @other_user = users(:two) # Make sure you have another user fixture or create a user dynamically
    @review = @lighthouse.reviews.create(content: 'Nice place!', rating: 4, user: @other_user)

    delete lighthouse_review_url(@lighthouse, @review)
    assert_redirected_to order_path(@lighthouse)
    follow_redirect!
    assert_match 'You can only delete your own reviews.', response.body
  end
end
