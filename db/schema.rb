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

ActiveRecord::Schema[8.1].define(version: 2026_04_24_000359) do
  create_table "children", force: :cascade do |t|
    t.string "address"
    t.date "birthdate"
    t.datetime "created_at", null: false
    t.string "gender"
    t.string "name"
    t.string "name_kana"
    t.text "notes"
    t.string "postal_code"
    t.string "status"
    t.datetime "updated_at", null: false
  end

  create_table "guardians", force: :cascade do |t|
    t.string "address"
    t.integer "child_id", null: false
    t.datetime "created_at", null: false
    t.string "email"
    t.string "name"
    t.string "name_kana"
    t.string "phone"
    t.string "relationship"
    t.datetime "updated_at", null: false
    t.index ["child_id"], name: "index_guardians_on_child_id"
  end

  create_table "health_records", force: :cascade do |t|
    t.integer "child_id", null: false
    t.string "condition"
    t.datetime "created_at", null: false
    t.decimal "height"
    t.text "notes"
    t.date "record_date"
    t.decimal "temperature"
    t.datetime "updated_at", null: false
    t.decimal "weight"
    t.index ["child_id"], name: "index_health_records_on_child_id"
  end

  create_table "support_records", force: :cascade do |t|
    t.string "category"
    t.integer "child_id", null: false
    t.text "content"
    t.datetime "created_at", null: false
    t.text "next_action"
    t.text "result"
    t.string "staff_name"
    t.date "support_date"
    t.datetime "updated_at", null: false
    t.index ["child_id"], name: "index_support_records_on_child_id"
  end

  add_foreign_key "guardians", "children"
  add_foreign_key "health_records", "children"
  add_foreign_key "support_records", "children"
end
