class EventsAddPartner < ActiveRecord::Migration
  def change
    change_table :events do |t|
       t.integer :partner_id
    end
    add_index :events, :partner_id
  end
end
