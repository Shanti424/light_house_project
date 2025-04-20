class CreateLighthouses < ActiveRecord::Migration[7.1]
  def change
    create_table :lighthouses do |t|
      t.string :name
      t.text :description
      t.string :address
      t.decimal :price
      t.integer :height
      t.integer :beacon_range
      t.string :power_source
      t.boolean :living_quarters
      t.boolean :foghorn_equiptted
      t.string :image_url

      t.timestamps
    end
  end
end
