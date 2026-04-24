class CreateChildren < ActiveRecord::Migration[8.1]
  def change
    create_table :children do |t|
      t.string :name
      t.string :name_kana
      t.date :birthdate
      t.string :gender
      t.string :postal_code
      t.string :address
      t.text :notes
      t.string :status

      t.timestamps
    end
  end
end
