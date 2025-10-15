class AddDeviseFieldsToUsers < ActiveRecord::Migration[8.0]
  def change
    change_table :users do |t|
      t.string   :reset_password_token
      t.datetime :reset_password_sent_at
      t.datetime :remember_created_at
      # Si tu veux confirmation email :
      # t.string   :confirmation_token
      # t.datetime :confirmed_at
      # t.datetime :confirmation_sent_at

      t.index :reset_password_token, unique: true
      # t.index :confirmation_token,   unique: true
    end
  end
end

