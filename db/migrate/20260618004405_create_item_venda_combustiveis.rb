class CreateItemVendaCombustiveis < ActiveRecord::Migration[8.1]
  def change
    create_table :item_venda_combustiveis do |t|
      t.decimal :litros,
                precision: 10,
                scale: 2,
                null: false

      t.decimal :preco_unitario,
                precision: 10,
                scale: 2,
                null: false

      t.decimal :valor_total,
                precision: 10,
                scale: 2,
                null: false

      t.references :venda,
                   null: false,
                   foreign_key: true

      t.references :bico,
                   null: false,
                   foreign_key: true

      t.timestamps
    end
  end
end