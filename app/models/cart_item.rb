# == Schema Information
#
# Table name: cart_items
#
#  id            :bigint           not null, primary key
#  quantity      :integer
#  created_at    :datetime         not null
#  updated_at    :datetime         not null
#  cart_id       :bigint           not null
#  lighthouse_id :bigint           not null
#
# Indexes
#
#  index_cart_items_on_cart_id        (cart_id)
#  index_cart_items_on_lighthouse_id  (lighthouse_id)
#
# Foreign Keys
#
#  fk_rails_...  (cart_id => carts.id)
#  fk_rails_...  (lighthouse_id => lighthouses.id)
#
class CartItem < ApplicationRecord
  belongs_to :cart
  belongs_to :lighthouse
  validates :quantity, numericality: { greater_than: 0 }
end
