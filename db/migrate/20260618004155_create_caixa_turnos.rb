class CreateCaixaTurnos < ActiveRecord::Migration[8.1]
  def change
    create_table :caixa_turnos do |t|
      t.decimal :saldo_inicial,
                precision: 10,
                scale: 2,
                null: false

      t.decimal :saldo_final,
                precision: 10,
                scale: 2

      t.references :funcionario,
                   null: false,
                   foreign_key: true

      t.references :turno,
                   null: false,
                   foreign_key: true

      t.timestamps
    end
  end
end