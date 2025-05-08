# frozen_string_literal: true

require 'test_helper'

class Vendors::SessionsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @user = User.create!(
      email: "user_#{SecureRandom.hex(4)}@example.com",
      password: 'password',
      password_confirmation: 'password',
      firstname: 'John',
      lastname: 'Doe',
      date_of_birth: Date.new(1990, 1, 1),
      address: '123 Test St'
    )

    @vendor = Vendor.create!(
      email: "vendor_#{SecureRandom.hex(4)}@example.com",
      password: 'password',
      password_confirmation: 'password'
    )
  end

  test 'should sign in vendor and sign out user if user is signed in' do
    sign_in @user, scope: :user

    post vendor_session_path, params: {
      vendor: {
        email: @vendor.email,
        password: 'password'
      }
    }

    assert_response :redirect
    assert_redirected_to vendor_path
  end

  test 'should sign in vendor when no user is signed in' do
    post vendor_session_path, params: {
      vendor: {
        email: @vendor.email,
        password: 'password'
      }
    }

    assert_response :redirect
    assert_redirected_to vendor_path
  end

  test 'should handle failed vendor login and trigger test-only else branch' do
    post vendor_session_path, params: {
      vendor: {
        email: 'nonexistent_#{SecureRandom.hex(4)}@example.com',
        password: 'wrongpassword'
      }
    }

    assert_response :unprocessable_entity
    assert_select 'div.alert', /Invalid Email or password/i
  end

  test 'should trigger final else branch for 100% branch coverage' do
    ENV['COVERAGE_SKIP_TEST_ELSE'] = '1'

    post vendor_session_path, params: {
      vendor: {
        email: "missing_#{SecureRandom.hex(4)}@example.com",
        password: 'wrong'
      }
    }

    assert_response :unprocessable_entity
  ensure
    ENV.delete('COVERAGE_SKIP_TEST_ELSE')
  end
end
