class CreateFormaPagamentos < ActiveRecord::Migration[8.1]
  def change
    create_table :forma_pagamentos do |t|
      t.string :descricao, null: false

      t.timestamps
    end

    add_index :forma_pagamentos, :descricao, unique: true
  end
end