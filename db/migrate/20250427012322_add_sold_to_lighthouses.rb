class AddSoldToLighthouses < ActiveRecord::Migration[7.1]
  def change
    add_column :lighthouses, :sold, :boolean, default: false
  end
end
