class AddDefaultValuesToVisitCounts < ActiveRecord::Migration[7.1]
  def change
    change_column_default :visits, :visit_count, 0
    change_column_default :visits, :image_count, 0
  end
end
