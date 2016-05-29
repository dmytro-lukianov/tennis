class UsersAddFields < ActiveRecord::Migration
  def change
    change_table :users do |t|
      t.text :about
      t.boolean :isadmin, default: false
      t.boolean :istrainer, default: false
    end
  end
end
