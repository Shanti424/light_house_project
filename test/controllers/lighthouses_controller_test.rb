# frozen_string_literal: true

require 'test_helper'

class LighthousesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @vendor = vendors(:one)
    @lighthouse = lighthouses(:alpha)
    sign_in @vendor
  end

  test 'should get index' do
    get lighthouses_url
    assert_response :success
  end

  test 'should get new' do
    get new_lighthouse_url
    assert_response :success
  end

  test 'should create lighthouse' do
    assert_difference('Lighthouse.count') do
      post lighthouses_url, params: {
        lighthouse: {
          name:                'Gamma Light',
          address:             '789 Sea Lane',
          power_source:        'wind',
          beacon_range:        1200,
          height:              65,
          price:               120_000,
          description:         'Wind-powered lighthouse.',
          living_quarters:     true,
          foghorn_equiptted:   false,
          registered_for_hunt: false
        }
      }
    end

    assert_redirected_to vendor_url
  end

  test 'should show lighthouse' do
    get lighthouse_url(@lighthouse)
    assert_response :success
  end

  test 'should get edit' do
    get edit_lighthouse_url(@lighthouse)
    assert_response :success
  end

  test 'should update lighthouse' do
    patch lighthouse_url(@lighthouse), params: {
      lighthouse: {
        name: 'Updated Beacon'
      }
    }
    assert_redirected_to vendor_url
    @lighthouse.reload
    assert_equal 'Updated Beacon', @lighthouse.name
  end

  test 'should destroy lighthouse' do
    assert_difference('Lighthouse.count', -1) do
      delete lighthouse_url(@lighthouse)
    end

    assert_redirected_to vendor_url
  end
  test 'should not create lighthouse without valid parameters' do
    assert_no_difference('Lighthouse.count') do
      post lighthouses_url, params: { lighthouse: { name: '', location: '' } }
    end
    assert_response :unprocessable_entity # Expecting a 422 Unprocessable Entity for invalid data
  end

  test 'should create lighthouse with valid parameters' do
    assert_difference('Lighthouse.count', 1) do
      post lighthouses_url, params: {
        lighthouse: {
          name:                'Cape Horn',
          address:             '123 Sea Shore Rd',
          power_source:        'Solar',
          beacon_range:        15.0,
          height:              30.0,
          price:               1_000_000.0,
          description:         'Test lighthouse',
          living_quarters:     true,
          foghorn_equiptted:   true,
          registered_for_hunt: false
        }
      }
    end
    assert_redirected_to vendor_path
  end
  test 'should not update lighthouse with invalid parameters' do
    lighthouse = lighthouses(:one)
    patch lighthouse_url(lighthouse), params: { lighthouse: { name: '', location: '' } }
    assert_response :unprocessable_entity # Expecting a 422 Unprocessable Entity
  end

  test 'should update lighthouse with valid parameters' do
    lighthouse = lighthouses(:one)
    patch lighthouse_url(lighthouse),
          params: { lighthouse: { name: 'Updated Lighthouse', location: 'Updated Location' } }
    assert_redirected_to vendor_path
  end
  test 'should not allow unauthenticated user to access new lighthouse form' do
    sign_out @vendor # Ensure user is signed out
    get new_lighthouse_url
    assert_redirected_to new_vendor_session_path # Assuming you redirect to login page
  end

  # new

  test 'should not destroy lighthouse if not authenticated' do
    lighthouse = vendors(:one).lighthouses.first
    sign_out @vendor
    assert_no_difference('Lighthouse.count') do
      delete lighthouse_url(lighthouse)
    end

    assert_response :redirect
    assert_redirected_to new_vendor_session_url
    assert_not_nil flash['alert']
  end

  test 'should not get edit if lack permissions' do
    vendor = vendors(:one)
    vendor2 = vendors(:two)
    lighthouse = vendor.lighthouses.first
    sign_out @vendor
    sign_in vendor2

    get edit_lighthouse_url(lighthouse)

    assert_response :redirect
    assert_redirected_to vendor_url
    assert_not_nil flash['alert']
  end

  test 'should not destroy lighthouse if lack permissions' do
    vendor = vendors(:one)
    vendor2 = vendors(:two)
    lighthouse = vendor.lighthouses.first
    sign_out @vendor
    sign_in vendor2

    assert_no_difference('Lighthouse.count') do
      delete lighthouse_url(lighthouse)
    end
    assert_response :redirect
    assert_redirected_to vendor_url
    assert_not_nil flash['alert']
  end
  test 'should not update lighthouse if lack permissions' do
    vendor = vendors(:one)
    vendor2 = vendors(:two)
    lighthouse = vendor.lighthouses.first
    sign_out @vendor
    sign_in vendor2

    patch lighthouse_url(lighthouse), params: {
      lighthouse: {
        name:        'Unauthorized Update Attempt',
        description: 'This should not succeed.'
      }
    }

    assert_response :redirect
    assert_redirected_to vendor_url
    assert_not_nil flash['alert']

    # Optionally confirm no update happened:
    lighthouse.reload
    assert_not_equal 'Unauthorized Update Attempt', lighthouse.name
  end
  test 'should not get new if not authenticated' do
    sign_out @vendor
    get new_lighthouse_url
    assert_response :redirect
    assert_redirected_to new_vendor_session_url
    assert_not_nil flash['alert']
  end

  test 'should not create lighthouse if not authenticated' do
    sign_out @vendor
    assert_no_difference('Lighthouse.count') do
      post lighthouses_url, params: {
        lighthouse: {
          name:        'New Lighthouse',
          description: 'A new lighthouse added to the system.'
        }
      }
    end
    assert_response :redirect
    assert_redirected_to new_vendor_session_url
    assert_not_nil flash['alert']
  end

  test 'should not get edit if not authenticated' do
    lighthouse = vendors(:one).lighthouses.first
    sign_out @vendor
    get edit_lighthouse_url(lighthouse)
    assert_response :redirect
    assert_redirected_to new_vendor_session_url
    assert_not_nil flash['alert']
  end

  test 'should not update lighthouse if not authenticated' do
    lighthouse = vendors(:one).lighthouses.first
    sign_out @vendor
    assert_no_difference('Lighthouse.count') do
      patch lighthouse_url(lighthouse), params: {
        lighthouse: {
          name:        'Updated Lighthouse',
          description: 'Updated description of the lighthouse.'
        }
      }
    end
    assert_response :redirect
    assert_redirected_to new_vendor_session_url
    assert_not_nil flash['alert']
  end
  test 'should create lighthouse with image' do
    image = fixture_file_upload('hunt.png', 'image/jpeg')

    assert_difference('Lighthouse.count') do
      post lighthouses_url, params: {
        lighthouse: {
          name:                'Gamma Light',
          address:             '789 Sea Lane',
          power_source:        'wind',
          beacon_range:        1200,
          height:              65,
          price:               120_000,
          description:         'Wind-powered lighthouse.',
          living_quarters:     true,
          foghorn_equiptted:   false,
          registered_for_hunt: false,
          image:               image
        }
      }
    end

    assert_redirected_to vendor_url
  end
  test 'should update lighthouse with image' do
    image = fixture_file_upload('hunt.png', 'image/jpeg')

    patch lighthouse_url(@lighthouse), params: {
      lighthouse: {
        name:  'Updated Beacon with Image',
        image: image
      }
    }

    assert_redirected_to vendor_url
    @lighthouse.reload
    assert_equal 'Updated Beacon with Image', @lighthouse.name
    assert_not_nil @lighthouse.image_url
  end
end
