class AddForeignKeysToLighthouse < ActiveRecord::Migration[7.1]
  def change
      # Add foreign key to lighthouses table
      add_reference :lighthouses, :user, null: false, foreign_key: true
  end
end
