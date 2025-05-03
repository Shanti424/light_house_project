class CreatePlanVisits < ActiveRecord::Migration[7.1]
  def change
    create_table :plan_visits do |t|
      t.references :user, null: false, foreign_key: true
      t.references :lighthouse, null: false, foreign_key: true
      t.date :visit_date

      t.timestamps
    end
  end
end
