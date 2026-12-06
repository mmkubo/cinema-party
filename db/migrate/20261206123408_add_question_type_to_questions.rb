class AddQuestionTypeToQuestions < ActiveRecord::Migration[8.0]
  def change
    add_column :questions, :question_type, :string,
             default: "title_search", null: false
  end
end
