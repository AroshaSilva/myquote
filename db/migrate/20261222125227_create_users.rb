class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :first_name
      t.string :last_name, null: false
      t.string :email, null: false
      t.string :password_digest, null: false
      t.boolean :is_admin, null: false, default: false
      t.string :account_status, null: false, default: "Active"

      t.timestamps
    end
    add_index :users, :email, unique: true
  end
end
