class CreateCargos < ActiveRecord::Migration[8.1]
  def change
    create_table :cargos do |t|
      t.string :nome, null: false

      t.timestamps
    end

    add_index :cargos, :nome, unique: true
  end
end