class CreateGuardians < ActiveRecord::Migration[8.1]
  def change
    create_table :guardians do |t|
      t.references :child, null: false, foreign_key: true
      t.string :name
      t.string :name_kana
      t.string :relationship
      t.string :phone
      t.string :email
      t.string :address

      t.timestamps
    end
  end
end
