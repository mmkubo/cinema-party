class CreateQuestions < ActiveRecord::Migration[8.0]
  def change
    create_table :questions do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title
      t.text :body
      t.string :urgency
      t.string :target_kind
      t.boolean :found

      t.timestamps
    end
  end
end
