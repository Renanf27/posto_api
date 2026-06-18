class CreateBicos < ActiveRecord::Migration[8.1]
  def change
    create_table :bicos do |t|
      t.integer :numero, null: false

      t.references :bomba, null: false, foreign_key: true

      t.references :tanque, null: false, foreign_key: true

      t.timestamps
    end
  end
end