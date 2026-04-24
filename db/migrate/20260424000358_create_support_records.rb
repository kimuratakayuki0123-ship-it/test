class CreateSupportRecords < ActiveRecord::Migration[8.1]
  def change
    create_table :support_records do |t|
      t.references :child, null: false, foreign_key: true
      t.string :staff_name
      t.date :support_date
      t.string :category
      t.text :content
      t.text :result
      t.text :next_action

      t.timestamps
    end
  end
end
