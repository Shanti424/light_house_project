# == Schema Information
#
# Table name: lighthouses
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
end
