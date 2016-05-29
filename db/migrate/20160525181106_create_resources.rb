class CreateResources < ActiveRecord::Migration
  def change
    create_table :resources do |t|
      t.text :title, null:false
      t.string :eventcolor, null:false

      t.timestamps null: false
    end
  end
end
