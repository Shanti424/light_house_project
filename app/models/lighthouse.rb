# frozen_string_literal: true

# == Schema Information
#
# Table name: lighthouses
#
#  id                  :bigint           not null, primary key
#  address             :string
#  beacon_range        :integer
#  description         :text
#  foghorn_equiptted   :boolean
#  height              :integer
#  image_url           :string
#  living_quarters     :boolean
#  name                :string
#  power_source        :string
#  price               :decimal(, )
#  registered_for_hunt :boolean          default(FALSE), not null
#  sold                :boolean          default(FALSE)
#  created_at          :datetime         not null
#  updated_at          :datetime         not null
#  user_id             :bigint
#  vendor_id           :bigint           not null
#
# Indexes
#
#  index_lighthouses_on_user_id    (user_id)
#  index_lighthouses_on_vendor_id  (vendor_id)
#
# Foreign Keys
#
#  fk_rails_...  (user_id => users.id)
#  fk_rails_...  (vendor_id => vendors.id)
#

#  id                :bigint           not null, primary key
#  address           :string
#  beacon_range      :integer
#  description       :text
#  foghorn_equiptted :boolean
#  height            :integer
#  image_url         :string
#  living_quarters   :boolean
#  name              :string
#  power_source      :string
#  price             :decimal(, )
#  created_at        :datetime         not null
#  updated_at        :datetime         not null
#
class Lighthouse < ApplicationRecord
  belongs_to :vendor
  has_many :order_items, dependent: :destroy

  belongs_to :user, optional: true
  has_many :wishlist_items,dependent: :destroy
  has_many :users_who_wishlisted, through: :wishlist_items, source: :user
  # has

  has_many :orders, through: :order_items,dependent: :destroy

  has_many :visits, dependent: :destroy
  has_many :cart_items, dependent: :destroy

  has_many :reviews, dependent: :destroy
  has_many :plan_visits,dependent: :destroy
  # has_one_attached :image

  validates :name, :price, :power_source, :beacon_range, presence: true
  validates :registered_for_hunt, inclusion: { in: [true, false] }
end
