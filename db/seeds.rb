# frozen_string_literal: true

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
    image_url: "Lighthouse_1.png"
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
    image_url: "Lighthouse_1.png"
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
    image_url: "Lighthouse_1.png"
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
    image_url: "Lighthouse_1.png"
  }
])

user1 = User.create!(
  email:    'bob@email.com',
  password: 'password'
)
 
user2 = User.create!(
  email:    'alice@email.com',
  password: 'password'
)