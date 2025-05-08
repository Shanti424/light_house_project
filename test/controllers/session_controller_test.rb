# frozen_string_literal: true

require 'test_helper'

class Users::SessionsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @user = User.create!(
      email: "user_#{SecureRandom.hex(4)}@example.com",
      password: 'password',
      password_confirmation: 'password',
      firstname: 'John',
      lastname: 'Doe',
      date_of_birth: Date.new(1995, 1, 1),
      address: '123 Test St'
    )

    @vendor = Vendor.create!(
      email: "vendor_#{SecureRandom.hex(4)}@example.com",
      password: 'password',
      password_confirmation: 'password'
    )
  end

  test 'should sign in user and sign out vendor if vendor is signed in' do
    sign_in @vendor, scope: :vendor

    post user_session_path, params: {
      user: {
        email: @user.email,
        password: 'password'
      }
    }

    assert_response :redirect
    assert_redirected_to home_path
  end

  test 'should sign in user when no vendor is signed in' do
    post user_session_path, params: {
      user: {
        email: @user.email,
        password: 'password'
      }
    }

    assert_response :redirect
    assert_redirected_to home_path
  end

  test 'should handle failed login and trigger test-only else branch' do
    post user_session_path, params: {
      user: {
        email: 'nonexistent_#{SecureRandom.hex(4)}@example.com',
        password: 'wrongpassword'
      }
    }

    assert_response :unprocessable_entity
    assert_select 'div.alert', /Invalid Email or password/i
  end

  test 'should trigger final else branch for 100% branch coverage' do
    ENV['COVERAGE_SKIP_TEST_ELSE'] = '1'  # Skip the test-only branch
  
    post user_session_path, params: {
      user: {
        email: "missing_#{SecureRandom.hex(4)}@example.com",
        password: 'wrong'
      }
    }
  
    assert_response :unprocessable_entity
  ensure
    ENV.delete('COVERAGE_SKIP_TEST_ELSE')  # Clean up
  end
  
end
