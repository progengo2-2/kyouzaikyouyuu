class CreateAccounts < ActiveRecord::Migration[8.1]
  def change
    create_table :accounts do |t|
      t.string :name
      t.string :num
      t.string :dep
      t.string :pass

      t.timestamps
    end
  end
end
