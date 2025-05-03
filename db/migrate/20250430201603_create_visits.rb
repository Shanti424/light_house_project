class CreateVisits < ActiveRecord::Migration[7.1]
  def change
    create_table :visits do |t|
      t.references :user, null: false, foreign_key: true
      t.references :lighthouse, null: false, foreign_key: true
      t.text :remarks
      t.integer :visit_count
      t.integer :image_count

      t.timestamps
    end
  end
end
