# frozen_string_literal: true

require 'faker'
Lighthouse.destroy_all
Vendor.destroy_all
User.destroy_all

# Create Vendors
surya = Vendor.create!(email: 'surya@example.com', password: 'password123', password_confirmation: 'password123')

vendor = Vendor.create!(
  email:                 'vendor1@example.com',
  password:              'password123',
  password_confirmation: 'password123'
)

# Create Users from seed
user1 = User.create!(
  email:     'shanti@email.com',
  password:  'password',
  firstname: 'shanti',

  lastname:'tamang',
  date_of_birth: Date.new(1990, 1, 1),
  address: "Memphis, USA"
  #user1
  )


user2 = User.create!(
  email:     'alice@email.com',
  password:  'password',
  firstname: 'alice',

  lastname:'bob',
  date_of_birth: Date.new(1967, 1, 1),
  address: "Memphis, USA"

)

# Create Lighthouses and associate them with users

Lighthouse.create!([

                     {
                       name:                'Cape Hatteras Lighthouse',
                       description:         'Iconic black and white striped lighthouse in North Carolina.',
                       address:             'Memphis, TN',
                       price:               600.99,
                       height:              210,
                       beacon_range:        20,
                       power_source:        'solar',
                       living_quarters:     true,
                       foghorn_equiptted:   true,
                       image_url:           'lighthouse_1.png',
                       vendor:              vendor,
                       user:                user1,  # Assign user1 to this lighthouse
                       registered_for_hunt: false
                     },
                     {
                       name:                'Portland Head Light',
                       description:         'Historic lighthouse located in Maine, overlooking dramatic rocky cliffs.',
                       address:             'Memphis, TN',
                       price:               450.00,
                       height:              80,
                       beacon_range:        18,
                       power_source:        'electric',
                       living_quarters:     false,
                       foghorn_equiptted:   true,
                       image_url:           'l20.avif',
                       vendor:              vendor,
                       user:                user1,  # Assign user2 to this lighthouse
                       registered_for_hunt: false
                     },
                     {
                       name:                'Ponce de Leon Inlet Lighthouse',
                       description:         'One of the tallest lighthouses in Florida with a rich maritime museum.',
                       address:             'Memphis, TN',
                       price:               725.50,
                       height:              175,
                       beacon_range:        25,
                       power_source:        'gas',
                       living_quarters:     true,
                       foghorn_equiptted:   false,
                       image_url:           'l21.avif',
                       vendor:              vendor,
                       user:                user1,  # Assign user1 to this lighthouse
                       registered_for_hunt: false
                     },
                     {
                       name:                'Split Rock Lighthouse',
                       description:         "Scenic lighthouse perched on a cliff along Lake Superior's shore.",
                       address:             'Memphis, TN',
                       price:               520.75,
                       height:              100,
                       beacon_range:        15,
                       power_source:        'solar',
                       living_quarters:     true,
                       foghorn_equiptted:   true,
                       image_url:           'l22.avif',
                       vendor:              vendor,
                       user:                user2,  # Assign user2 to this lighthouse
                       registered_for_hunt: false
                     }
                   ])
# Add 20 more diverse lighthouses for visual richness in the feed
image_names = (1..19).map { |i| "l#{i}.avif" }

lighthouse_names = [
  'Cape Serenity Light',
  'Stormwatch Beacon',
  'Azure Coast Lighthouse',
  'Eagle Point Light',
  'Coral Reef Tower',
  'Silver Bay Beacon',
  'Twilight Edge Light',
  'Golden Horizon Light',
  'Mooncliff Tower',
  'Windward Watch',
  'Starfall Lighthouse',
  'Whispering Shore Beacon',
  'Oceancrest Light',
  'Rockspire Beacon',
  'Beacon of Tranquility',
  'Northwind Light',
  'Sunset Bluff Tower',
  'Harborhold Beacon',
  'Frostcape Light'
]

19.times do |i|
  Lighthouse.create!(
    name:                lighthouse_names[i],
    description:         Faker::Lorem.sentence(word_count: 12),
    address:             Faker::Address.city,
    price:               rand(100..1000),
    height:              rand(50..250),
    beacon_range:        rand(10..30),
    power_source:        %w[solar gas electric].sample,
    living_quarters:     [true, false].sample,
    foghorn_equiptted:   [true, false].sample,
    image_url:           image_names[i % image_names.length],
    vendor:              vendor,
    user:                User.all.sample,
    registered_for_hunt: false
  )
end

puts 'Seed data created successfully!'
