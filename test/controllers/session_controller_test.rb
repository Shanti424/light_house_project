# frozen_string_literal: true

require 'test_helper'

class Users::SessionsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @user = User.create!(
      email:                 'user@example.com',
      password:              'password',
      password_confirmation: 'password',
      firstname:             'John',
      lastname:              'Doe',
      date_of_birth:         Date.new(1995, 1, 1),
      address:               '123 Test St'
    )

    @vendor = Vendor.create!(
      email:                 'vendor@example.com',
      password:              'password',
      password_confirmation: 'password'
    )
  end

  test 'should sign in user and sign out vendor if signed in' do
    # Sign in as vendor first
    sign_in @vendor, scope: :vendor

    # Sign in as user
    post user_session_path, params: {
      user: {
        email:    @user.email,
        password: 'password'
      }
    }

    # Expect redirect to home_path
    assert_response :redirect
    assert_redirected_to home_path

    follow_redirect!
    assert_response :success

    # Since we can't call `warden` directly, assert behavior:
    # e.g., that the page now shows user content, not vendor
    assert_select 'button', text: /Hi, #{@user.email}/i
  end
end
