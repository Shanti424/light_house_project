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

  test 'should search lighthouses' do
    get lighthouse_search_path, params: { query: 'Beacon' } # Adjust query if needed
    assert_response :success
    assert_template :index
  end

  test 'should show detail view' do
    get lighthouse_detail_path(@lighthouse)
    assert_response :success
  end

  test 'should get plan visit form' do
    get plan_visit_path(@lighthouse)
    assert_response :success
  end

  test 'should get index without filters' do
    get home_url
    assert_response :success
    assert_not_nil assigns(:lighthouses)
  end

  test 'should filter by power source' do
    get home_url, params: { power_source: 'electric' }
    assert_response :success
    assert(assigns(:lighthouses).all? { |l| l.power_source == 'electric' })
  end

  test 'should sort by price ascending' do
    get home_url, params: { sort: 'price_asc' }
    assert_response :success
    prices = assigns(:lighthouses).map(&:price)
    assert_equal prices.sort, prices
  end

  test 'should sort by price descending' do
    get home_url, params: { sort: 'price_desc' }
    assert_response :success
    prices = assigns(:lighthouses).map(&:price)
    assert_equal prices.sort.reverse, prices
  end

  test 'should sort by name ascending' do
    get home_url, params: { sort: 'name_asc' }
    assert_response :success
    names = assigns(:lighthouses).map(&:name)
    assert_equal names.sort, names
  end

  test 'should sort by name descending' do
    get home_url, params: { sort: 'name_desc' }
    assert_response :success
    names = assigns(:lighthouses).map(&:name)
    assert_equal names.sort.reverse, names
  end
  test 'should redirect if search query is blank' do
    sign_in users(:one)
    get lighthouse_search_url, params: { query: '' }

    assert_redirected_to home_path
    assert_equal 'Search field cannot be blank.', flash[:alert]
  end
  test 'should return results matching query' do
    sign_in users(:one)
    get lighthouse_search_url, params: { query: 'Alpha' }

    assert_response :success
    assert(assigns(:lighthouses).any? { |l| l.name.include?('Alpha') })
  end
  test 'should use default sort when sort param is invalid or missing' do
    get home_url, params: { sort: 'invalid_value' }
    assert_response :success

    # Optional: assert default behavior, depending on what your controller does
    # Example: assert that the default ordering is by created_at or id
    # assert_equal Lighthouse.order(created_at: :desc).pluck(:id), assigns(:lighthouses).pluck(:id)
  end
  test 'should show lighthouse' do
    get lighthouse_detail_path(@lighthouse)
    assert_response :success
    assert_equal @lighthouse, assigns(:lighthouse)
  end
end
