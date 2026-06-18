class CreateFuncionarios < ActiveRecord::Migration[8.1]
  def change
    create_table :funcionarios do |t|
      t.string :nome, null: false
      t.string :cpf, null: false
      t.string :telefone

      t.references :cargo, null: false, foreign_key: true

      t.timestamps
    end

    add_index :funcionarios, :cpf, unique: true
  end
end