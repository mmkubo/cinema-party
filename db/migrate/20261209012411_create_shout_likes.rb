class CreateShoutLikes < ActiveRecord::Migration[8.0]
  def change
    create_table :shout_likes do |t|
      t.references :user, null: false, foreign_key: true
      t.references :shout, null: false, foreign_key: true

      t.timestamps
    end
  end
end
