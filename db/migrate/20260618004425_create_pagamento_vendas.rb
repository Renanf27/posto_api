class CreatePagamentoVendas < ActiveRecord::Migration[8.1]
  def change
    create_table :pagamento_vendas do |t|
      t.decimal :valor,
                precision: 10,
                scale: 2,
                null: false

      t.references :venda,
                   null: false,
                   foreign_key: true

      t.references :forma_pagamento,
                   null: false,
                   foreign_key: { to_table: :forma_pagamentos }

      t.timestamps
    end
  end
end