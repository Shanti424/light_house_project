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

Lighthouse.create!([
  {
    name: "Cape Hatteras Lighthouse",
    description: "Iconic black and white striped lighthouse in North Carolina.",
    address: "Memphis, TN",
    price: 600.99,
    height: 210,
    beacon_range: 20,
    power_source: "solar",
    living_quarters: true,
    foghorn_equiptted: true,
    image_url: "https://example.com/hatteras.jpg",
    vendor:          vendor
  },
  {
    name: "Portland Head Light",
    description: "Historic lighthouse located in Maine, overlooking dramatic rocky cliffs.",
    address: "Memphis, TN",
    price: 450.00,
    height: 80,
    beacon_range: 18,
    power_source: "electric",
    living_quarters: false,
    foghorn_equiptted: true,
    image_url: "https://example.com/portland.jpg",
    vendor:          vendor
  },
  {
    name: "Ponce de Leon Inlet Lighthouse",
    description: "One of the tallest lighthouses in Florida with a rich maritime museum.",
    address: "Memphis, TN",
    price: 725.50,
    height: 175,
    beacon_range: 25,
    power_source: "gas",
    living_quarters: true,
    foghorn_equiptted: false,
    image_url: "https://example.com/ponce.jpg",
    vendor:          vendor
  },
  {
    name: "Split Rock Lighthouse",
    description: "Scenic lighthouse perched on a cliff along Lake Superior's shore.",
    address: "Memphis, TN",
    price: 520.75,
    height: 100,
    beacon_range: 15,
    power_source: "solar",
    living_quarters: true,
    foghorn_equiptted: true,
    image_url: "https://example.com/splitrock.jpg",
    vendor:          vendor
  }
])

