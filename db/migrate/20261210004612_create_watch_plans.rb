class CreateWatchPlans < ActiveRecord::Migration[8.0]
  def change
    create_table :watch_plans do |t|
      t.references :user, null: false, foreign_key: true
      t.references :movie, null: false, foreign_key: true
      t.date :watch_date

      t.timestamps
    end
  end
end
