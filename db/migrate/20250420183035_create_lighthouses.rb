class CreateLighthouses < ActiveRecord::Migration[7.1]
  def change
    create_table :lighthouses do |t|
      t.string :name
      t.text :description
      t.integer :price
      t.integer :height
      t.integer :beacon_range
      t.string :power_source
      t.boolean :living_quarters

      t.timestamps
    end
  end
end
