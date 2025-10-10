
class CreateLinks < ActiveRecord::Migration[8.0]
  def change
    create_table :links do |t|
      t.string :original_url, null: false
      t.string :code, null: false
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
    add_index :links, :code, unique: true
  end
end
