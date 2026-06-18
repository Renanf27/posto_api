class CreateVeiculos < ActiveRecord::Migration[8.1]
  def change
    create_table :veiculos do |t|
      t.string :placa, null: false
      t.string :modelo, null: false

      t.references :cliente, null: false, foreign_key: true

      t.timestamps
    end

    add_index :veiculos, :placa, unique: true
  end
end