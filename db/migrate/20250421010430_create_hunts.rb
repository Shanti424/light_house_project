class CreateHunts < ActiveRecord::Migration[7.1]
  def change
    create_table :hunts do |t|

      t.timestamps
    end
  end
end
