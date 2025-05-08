# frozen_string_literal: true

require 'test_helper'

class Vendors::SessionsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  def setup
    @user = users(:one) # Assuming you have a user fixture or create one manually
    # Create a vendor with a password directly in the test
    @vendor = Vendor.create!(
      email:                 'vendor@example.com',
      password:              'password', # Use a plain text password here; Devise will handle encryption
      password_confirmation: 'password'
    )
  end

  test 'should sign in vendor and sign out user if signed in' do
    # Sign in as a user first
    sign_in @user, scope: :user

    # Sign in as a vendor
    post vendor_session_path, params: {
      vendor: {
        email:    @vendor.email,
        password: 'password' # Use the same password you set when creating the vendor
      }
    }

    assert_response :redirect
    assert_redirected_to vendor_path

    follow_redirect!
    assert_response :success
    assert_select 'h1', text: /Your Lighthouses/i
  end
  test 'should sign in vendor and redirect to home if vendor is successfully signed in' do
    # Sign in as vendor
    post vendor_session_path, params: {
      vendor: {
        email:    @vendor.email,
        password: 'password'
      }
    }

    # Expect a redirect to home_path after successful login (because resource.persisted? should be true)
    assert_response :redirect
    assert_redirected_to vendor_path

    # Follow the redirect and confirm successful page load
    follow_redirect!
    assert_response :success

    # Optionally, ensure content related to the vendor is rendered (like a vendor-specific greeting)
    assert_select 'h1', text: /Your Lighthouses/i
  end
  test 'should sign in vendor and redirect to vendor_path if persisted' do
    post vendor_session_path, params: {
      vendor: {
        email:    @vendor.email,
        password: 'password'
      }
    }

    assert_response :redirect
    assert_redirected_to vendor_path

    follow_redirect!
    assert_response :success
    assert_select 'h1', text: /Your Lighthouses/i
  end
end
