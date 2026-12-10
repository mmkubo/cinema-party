class AddConstraintsToWatchPlans < ActiveRecord::Migration[8.0]
  def change
    change_column_null :watch_plans, :watch_date, false

    add_index :watch_plans,
              [:user_id, :movie_id, :watch_date],
              unique: true
  end
end
