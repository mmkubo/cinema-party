class SetDefaultFoundOnQuestions < ActiveRecord::Migration[8.0]
  def change
    change_column_default :questions, :found, from: nil, to: false
    change_column_null :questions, :found, false, false
  end
end
