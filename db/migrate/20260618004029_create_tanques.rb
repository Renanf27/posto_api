class CreateTanques < ActiveRecord::Migration[8.1]
  def change
    create_table :tanques do |t|
      t.string :identificacao, null: false

      t.decimal :capacidade,
                precision: 10,
                scale: 2,
                null: false

      t.decimal :volume_atual,
                precision: 10,
                scale: 2,
                null: false

      t.references :tipo_combustivel,
                   null: false,
                   foreign_key: { to_table: :tipo_combustiveis }

      t.timestamps
    end

    add_index :tanques, :identificacao, unique: true
  end
end