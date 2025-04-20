# frozen_string_literal: true

class CreateVendors < ActiveRecord::Migration[7.1]
  def change
    create_table :vendors do |t|
      t.string :email
      t.string :encrypted_password

      t.timestamps
    end
  end
end
