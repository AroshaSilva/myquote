class CreatePhilosophers < ActiveRecord::Migration[8.0]
  def change
    create_table :philosophers do |t|
      t.string :p_first_name
      t.string :p_last_name
      #Adding era helps us to correctly know whether they are,
      #- AD – Anno Domini / BC – Before Christ
      #BCE – Before Common Era / CE – Common Era
      t.integer :birth_year, limit: 4
      t.string :birth_era, limit: 3
      t.integer :death_year, limit: 4
      t.string :death_era, limit: 3
      t.text :biography
#'null: true' is not neccassary to mention as it is the default
      t.timestamps
    end
  end
end
