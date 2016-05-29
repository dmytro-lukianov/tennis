class CreateEvents < ActiveRecord::Migration
  def change
    create_table :events do |t|
      t.integer :resource_id, null:false
      t.integer :user_id, null:false
      t.datetime :start, null:false
      t.datetime :end, null:false
      t.boolean :need_partner, default:false

      t.timestamps null: false
    end
    add_index :events, :resource_id
    add_index :events, :user_id
    add_index :events, :start
    add_index :events, :end
  end
end
