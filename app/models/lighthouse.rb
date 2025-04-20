# frozen_string_literal: true

# == Schema Information
#
# Table name: lighthouses
#
#  id              :bigint           not null, primary key
#  beacon_range    :integer
#  description     :text
#  height          :integer
#  living_quarters :boolean
#  name            :string
#  power_source    :string
#  price           :integer
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#  vendor_id       :bigint           not null
#
# Indexes
#
#  index_lighthouses_on_vendor_id  (vendor_id)
#
# Foreign Keys
#
#  fk_rails_...  (vendor_id => vendors.id)
#
class Lighthouse < ApplicationRecord
  belongs_to :vendor

  validates :name, :price, :power_source, :beacon_range, presence: true
end
