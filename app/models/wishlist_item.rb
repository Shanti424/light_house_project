# == Schema Information
#
# Table name: wishlist_items
#
#  id            :bigint           not null, primary key
#  created_at    :datetime         not null
#  updated_at    :datetime         not null
#  lighthouse_id :bigint           not null
#  user_id       :bigint           not null
#
# Indexes
#
#  index_wishlist_items_on_lighthouse_id  (lighthouse_id)
#  index_wishlist_items_on_user_id        (user_id)
#
# Foreign Keys
#
#  fk_rails_...  (lighthouse_id => lighthouses.id)
#  fk_rails_...  (user_id => users.id)
#
class WishlistItem < ApplicationRecord
  belongs_to :user
  belongs_to :lighthouse
end
