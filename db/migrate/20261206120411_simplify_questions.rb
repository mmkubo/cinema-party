class SimplifyQuestions < ActiveRecord::Migration[8.0]
  def change
    rename_column :questions, :found, :resolved

    remove_column :questions, :urgency, :string
    remove_column :questions, :target_kind, :string

    add_column :questions, :urgent, :boolean, default: false, null: false
  end
end
