class CreateHealthRecords < ActiveRecord::Migration[8.1]
  def change
    create_table :health_records do |t|
      t.references :child, null: false, foreign_key: true
      t.date :record_date
      t.decimal :height
      t.decimal :weight
      t.decimal :temperature
      t.string :condition
      t.text :notes

      t.timestamps
    end
  end
end
