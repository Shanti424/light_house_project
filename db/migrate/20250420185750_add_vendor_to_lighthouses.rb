class AddVendorToLighthouses < ActiveRecord::Migration[7.1]
  def change
    add_reference :lighthouses, :vendor, null: false, foreign_key: true
  end
end
