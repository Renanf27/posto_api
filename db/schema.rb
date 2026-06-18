# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_06_18_004425) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "bicos", force: :cascade do |t|
    t.bigint "bomba_id", null: false
    t.datetime "created_at", null: false
    t.integer "numero", null: false
    t.bigint "tanque_id", null: false
    t.datetime "updated_at", null: false
    t.index ["bomba_id"], name: "index_bicos_on_bomba_id"
    t.index ["tanque_id"], name: "index_bicos_on_tanque_id"
  end

  create_table "bombas", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "identificacao", null: false
    t.string "status", null: false
    t.datetime "updated_at", null: false
    t.index ["identificacao"], name: "index_bombas_on_identificacao", unique: true
  end

  create_table "caixa_turnos", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "funcionario_id", null: false
    t.decimal "saldo_final", precision: 10, scale: 2
    t.decimal "saldo_inicial", precision: 10, scale: 2, null: false
    t.bigint "turno_id", null: false
    t.datetime "updated_at", null: false
    t.index ["funcionario_id"], name: "index_caixa_turnos_on_funcionario_id"
    t.index ["turno_id"], name: "index_caixa_turnos_on_turno_id"
  end

  create_table "cargos", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "nome", null: false
    t.datetime "updated_at", null: false
    t.index ["nome"], name: "index_cargos_on_nome", unique: true
  end

  create_table "clientes", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "nome", null: false
    t.string "telefone"
    t.datetime "updated_at", null: false
  end

  create_table "forma_pagamentos", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "descricao", null: false
    t.datetime "updated_at", null: false
    t.index ["descricao"], name: "index_forma_pagamentos_on_descricao", unique: true
  end

  create_table "funcionarios", force: :cascade do |t|
    t.bigint "cargo_id", null: false
    t.string "cpf", null: false
    t.datetime "created_at", null: false
    t.string "nome", null: false
    t.string "telefone"
    t.datetime "updated_at", null: false
    t.index ["cargo_id"], name: "index_funcionarios_on_cargo_id"
    t.index ["cpf"], name: "index_funcionarios_on_cpf", unique: true
  end

  create_table "item_venda_combustiveis", force: :cascade do |t|
    t.bigint "bico_id", null: false
    t.datetime "created_at", null: false
    t.decimal "litros", precision: 10, scale: 2, null: false
    t.decimal "preco_unitario", precision: 10, scale: 2, null: false
    t.datetime "updated_at", null: false
    t.decimal "valor_total", precision: 10, scale: 2, null: false
    t.bigint "venda_id", null: false
    t.index ["bico_id"], name: "index_item_venda_combustiveis_on_bico_id"
    t.index ["venda_id"], name: "index_item_venda_combustiveis_on_venda_id"
  end

  create_table "pagamento_vendas", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "forma_pagamento_id", null: false
    t.datetime "updated_at", null: false
    t.decimal "valor", precision: 10, scale: 2, null: false
    t.bigint "venda_id", null: false
    t.index ["forma_pagamento_id"], name: "index_pagamento_vendas_on_forma_pagamento_id"
    t.index ["venda_id"], name: "index_pagamento_vendas_on_venda_id"
  end

  create_table "tanques", force: :cascade do |t|
    t.decimal "capacidade", precision: 10, scale: 2, null: false
    t.datetime "created_at", null: false
    t.string "identificacao", null: false
    t.bigint "tipo_combustivel_id", null: false
    t.datetime "updated_at", null: false
    t.decimal "volume_atual", precision: 10, scale: 2, null: false
    t.index ["identificacao"], name: "index_tanques_on_identificacao", unique: true
    t.index ["tipo_combustivel_id"], name: "index_tanques_on_tipo_combustivel_id"
  end

  create_table "tipo_combustiveis", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "nome", null: false
    t.string "unidade_medida", null: false
    t.datetime "updated_at", null: false
    t.index ["nome"], name: "index_tipo_combustiveis_on_nome", unique: true
  end

  create_table "turnos", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "descricao", null: false
    t.time "hora_fim", null: false
    t.time "hora_inicio", null: false
    t.datetime "updated_at", null: false
  end

  create_table "veiculos", force: :cascade do |t|
    t.bigint "cliente_id", null: false
    t.datetime "created_at", null: false
    t.string "modelo", null: false
    t.string "placa", null: false
    t.datetime "updated_at", null: false
    t.index ["cliente_id"], name: "index_veiculos_on_cliente_id"
    t.index ["placa"], name: "index_veiculos_on_placa", unique: true
  end

  create_table "vendas", force: :cascade do |t|
    t.bigint "caixa_turno_id", null: false
    t.bigint "cliente_id", null: false
    t.datetime "created_at", null: false
    t.datetime "data_hora", null: false
    t.bigint "funcionario_id", null: false
    t.datetime "updated_at", null: false
    t.decimal "valor_total", precision: 10, scale: 2, null: false
    t.index ["caixa_turno_id"], name: "index_vendas_on_caixa_turno_id"
    t.index ["cliente_id"], name: "index_vendas_on_cliente_id"
    t.index ["funcionario_id"], name: "index_vendas_on_funcionario_id"
  end

  add_foreign_key "bicos", "bombas"
  add_foreign_key "bicos", "tanques"
  add_foreign_key "caixa_turnos", "funcionarios"
  add_foreign_key "caixa_turnos", "turnos"
  add_foreign_key "funcionarios", "cargos"
  add_foreign_key "item_venda_combustiveis", "bicos"
  add_foreign_key "item_venda_combustiveis", "vendas"
  add_foreign_key "pagamento_vendas", "forma_pagamentos"
  add_foreign_key "pagamento_vendas", "vendas"
  add_foreign_key "tanques", "tipo_combustiveis", column: "tipo_combustivel_id"
  add_foreign_key "veiculos", "clientes"
  add_foreign_key "vendas", "caixa_turnos"
  add_foreign_key "vendas", "clientes"
  add_foreign_key "vendas", "funcionarios"
end
