# frozen_string_literal: true

require 'test_helper'

class LighthouseControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
  setup do
    @user = users(:one)
    # You can create necessary test data here if needed.
    @lighthouse = lighthouses(:one) # Adjust this if needed.
    sign_in @user
  end

  test 'should plan visit' do
    get plan_visit_path(@lighthouse)
    assert_response :success
    # You can add further assertions if you want to check the content of the response.
  end

  test 'should schedule visit' do
    post schedule_visit_path(@lighthouse), params: { visit_date: '2025-05-06' }

    assert_redirected_to home_path(@lighthouse)
    # Check if the visit was actually scheduled and redirected properly.
    # You may want to verify that the visit was saved in the database or an email was sent.
  end

  test 'should cancel visit' do
    delete cancel_visit_path(@lighthouse)
    assert_redirected_to home_path(@lighthouse)
    # Verify that the visit was canceled. You may want to check that the record was deleted or updated.
  end
  test 'should get index' do
    get home_path
    assert_response :success
  end

  # test 'should search lighthouses' do
  #   get lighthouse_search_path, params: { query: 'Beacon' } # Adjust query if needed
  #   assert_response :success
  #   assert_template :index
  # end

  test 'should show lighthouse' do
    get lighthouse_detail_path(@lighthouse)
    assert_response :success
  end

  test 'should show detail view' do
    get lighthouse_detail_path(@lighthouse)
    assert_response :success
  end

  test 'should get plan visit form' do
    get plan_visit_path(@lighthouse)
    assert_response :success
  end

  # test 'should cancel visit' do
  #   # Create a visit first to cancel
  #   PlanVisit.create!(user: @user, lighthouse: @lighthouse, visit_date: '2025-05-10')

  #   delete cancel_visit_lighthouse_path(@lighthouse)
  #   assert_redirected_to home_path(@lighthouse)
  #   assert_not PlanVisit.exists?(user: @user, lighthouse: @lighthouse)
  # end
end
