# frozen_string_literal: true

# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Lighthouse.destroy_all
Vendor.destroy_all

surya = Vendor.create!(email: 'surya@example.com', password: 'password123', password_confirmation: 'password123')
shanti = Vendor.create!(email: 'shanti@example.com', password: 'secure_password',
                        password_confirmation: 'secure_password')
# Create a vendor
vendor = Vendor.create!(
  email:                 'vendor1@example.com',
  password:              'password123',
  password_confirmation: 'password123'
)

# Create lighthouses linked to this vendor
Lighthouse.create!(
  name:            'Oceanic Light',
  beacon_range:    100,
  height:          80,
  living_quarters: true,
  power_source:    'Solar',
  price:           500_000,
  description:     'Lighthouse by the sea',
  vendor:          vendor
)

Lighthouse.create!(
  name:            'Mountain Beacon',
  beacon_range:    150,
  height:          100,
  living_quarters: false,
  power_source:    'Wind',
  price:           750_000,
  description:     'Located on a cliff',
  vendor:          vendor
)
