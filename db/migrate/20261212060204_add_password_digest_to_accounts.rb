class AddPasswordDigestToAccounts < ActiveRecord::Migration[8.1]
  def change
    add_column :accounts, :password_digest, :string
  end
end
