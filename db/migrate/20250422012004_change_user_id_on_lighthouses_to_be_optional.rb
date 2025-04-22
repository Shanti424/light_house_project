# frozen_string_literal: true

class ChangeUserIdOnLighthousesToBeOptional < ActiveRecord::Migration[7.1]
  def change
    change_column_null :lighthouses, :user_id, true
  end
end
