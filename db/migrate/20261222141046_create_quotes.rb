class CreateQuotes < ActiveRecord::Migration[8.0]
  def change
    create_table :quotes do |t|
      t.references :user, null: false, foreign_key: true
      t.references :philosopher, null: true, foreign_key: true
      t.text :quote, null: false
      #pub_year null true as it refers to the year philosopher said it.
      #Quote uploaded time and date is automatically made by rails
      t.integer :pub_year, null: true
      t.text :up_user_comment, null: true 
      t.boolean :is_public, null:false, default: true

      t.timestamps
    end
  end
end
