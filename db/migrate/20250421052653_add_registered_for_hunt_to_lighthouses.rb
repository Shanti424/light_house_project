class AddRegisteredForHuntToLighthouses < ActiveRecord::Migration[7.1]
  def change
    add_column :lighthouses, :registered_for_hunt, :boolean, default: false, null: false
  end
end
