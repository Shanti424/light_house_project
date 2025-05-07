# frozen_string_literal: true

require 'test_helper'

class LighthouseControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
  setup do
    @user = users(:one)
    # You can create necessary test data here if needed.
    @lighthouse = lighthouses(:alpha) # Adjust this if needed.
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
  test 'should not schedule visit if invalid' do
    # Sign in the user if authentication is required
    @user = users(:one)
    sign_in @user

    # Attempt to schedule a visit with missing date (invalid)
    post schedule_visit_path(@lighthouse), params: { visit_date: '' }

    # Check that the response re-renders the form (not redirect)
    assert_response :success
    assert_template :plan_visit

    # Check flash alert
    assert_equal 'There was an issue scheduling your visit.', flash[:alert]

    # Confirm that no visit was created
    assert_nil PlanVisit.find_by(user: @user, lighthouse: @lighthouse)
  end

  test 'should cancel visit' do
    # Create a user and sign them in
    @user = users(:one) # Replace with actual fixture or create with FactoryBot
    sign_in @user

    # Schedule a visit
    visit_date = Date.today + 1.day
    PlanVisit.create!(user: @user, lighthouse: @lighthouse, visit_date: visit_date)

    # Perform the DELETE request to cancel
    delete cancel_visit_path(@lighthouse)

    # Assert redirect
    assert_redirected_to home_path(@lighthouse)

    # Assert flash message
    assert_equal 'Visit canceled successfully.', flash[:notice]

    # Assert that the visit no longer exists
    assert_nil PlanVisit.find_by(user: @user, lighthouse: @lighthouse)
  end
  test 'should not cancel visit if not found' do
    # Create a user and sign them in
    @user = users(:one) # Replace with fixture or FactoryBot
    sign_in @user

    # Ensure no visit exists
    assert_nil PlanVisit.find_by(user: @user, lighthouse: @lighthouse)

    # Perform the DELETE request to cancel
    delete cancel_visit_path(@lighthouse)

    # Assert redirect
    assert_redirected_to home_path(@lighthouse)

    # Assert flash alert is shown
    assert_equal 'No visit found to cancel.', flash[:alert]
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

  test 'should show detail view' do
    get lighthouse_detail_path(@lighthouse)
    assert_response :success
  end

  test 'should get plan visit form' do
    get plan_visit_path(@lighthouse)
    assert_response :success
  end
end
