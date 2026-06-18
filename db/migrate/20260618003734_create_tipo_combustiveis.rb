class CreateTipoCombustiveis < ActiveRecord::Migration[8.1]
  def change
    create_table :tipo_combustiveis do |t|
      t.string :nome, null: false
      t.string :unidade_medida, null: false

      t.timestamps
    end

    add_index :tipo_combustiveis, :nome, unique: true
  end
end