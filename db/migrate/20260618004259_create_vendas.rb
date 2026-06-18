class CreateVendas < ActiveRecord::Migration[8.1]
  def change
    create_table :vendas do |t|
      t.datetime :data_hora, null: false

      t.decimal :valor_total,
                precision: 10,
                scale: 2,
                null: false

      t.references :funcionario,
                   null: false,
                   foreign_key: true

      t.references :caixa_turno,
                   null: false,
                   foreign_key: { to_table: :caixa_turnos }

      t.references :cliente,
                   null: false,
                   foreign_key: true

      t.timestamps
    end
  end
end