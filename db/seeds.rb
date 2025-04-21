# frozen_string_literal: true

# Clear existing data
Lighthouse.destroy_all
Vendor.destroy_all
User.destroy_all

# Create Vendors
surya = Vendor.create!(email: 'surya@example.com', password: 'password123', password_confirmation: 'password123')
shanti = Vendor.create!(email: 'shanti@example.com', password: 'secure_password', password_confirmation: 'secure_password')

vendor = Vendor.create!(
  email:                 'vendor1@example.com',
  password:              'password123',
  password_confirmation: 'password123'
)

# Create Users
user1 = User.create!(
  email:    'shanti@example.com',
  password: 'password'
)

user2 = User.create!(
  email:    'john_doe@example.com',
  password: 'secure_password'
)

# Create Lighthouses and associate them with users
Lighthouse.create!([
                     {
                       name:              'Cape Hatteras Lighthouse',
                       description:       'Iconic black and white striped lighthouse in North Carolina.',
                       address:           'Memphis, TN',
                       price:             600.99,
                       height:            210,
                       beacon_range:      20,
                       power_source:      'solar',
                       living_quarters:   true,
                       foghorn_equiptted: true,
                       image_url:         'lighthouse_1.png',
                       vendor:            vendor,
                       user:              user1,  # Assign user1 to this lighthouse
                       registered_for_hunt: false
                     },
                     {
                       name:              'Portland Head Light',
                       description:       'Historic lighthouse located in Maine, overlooking dramatic rocky cliffs.',
                       address:           'Memphis, TN',
                       price:             450.00,
                       height:            80,
                       beacon_range:      18,
                       power_source:      'electric',
                       living_quarters:   false,
                       foghorn_equiptted: true,
                       image_url:         'lighthouse_1.png',
                       vendor:            vendor,
                       user:              user1,  # Assign user2 to this lighthouse
                       registered_for_hunt: false
                     },
                     {
                       name:              'Ponce de Leon Inlet Lighthouse',
                       description:       'One of the tallest lighthouses in Florida with a rich maritime museum.',
                       address:           'Memphis, TN',
                       price:             725.50,
                       height:            175,
                       beacon_range:      25,
                       power_source:      'gas',
                       living_quarters:   true,
                       foghorn_equiptted: false,
                       image_url:         'lighthouse_1.png',
                       vendor:            vendor,
                       user:              user1,  # Assign user1 to this lighthouse
                       registered_for_hunt: false
                     },
                     {
                       name:              'Split Rock Lighthouse',
                       description:       "Scenic lighthouse perched on a cliff along Lake Superior's shore.",
                       address:           'Memphis, TN',
                       price:             520.75,
                       height:            100,
                       beacon_range:      15,
                       power_source:      'solar',
                       living_quarters:   true,
                       foghorn_equiptted: true,
                       image_url:         'lighthouse_1.png',
                       vendor:            vendor,
                       user:              user2,  # Assign user2 to this lighthouse
                       registered_for_hunt: false
                     }
                   ])

puts 'Seed data created successfully!'
