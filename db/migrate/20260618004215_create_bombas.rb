class CreateBombas < ActiveRecord::Migration[8.1]
  def change
    create_table :bombas do |t|
      t.string :identificacao, null: false
      t.string :status, null: false

      t.timestamps
    end

    add_index :bombas, :identificacao, unique: true
  end
end