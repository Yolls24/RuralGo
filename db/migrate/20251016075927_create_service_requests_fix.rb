class CreateServiceRequestsFix < ActiveRecord::Migration[8.0]
  def change
    # Crée la table uniquement si elle n'existe pas
    create_table :service_requests, if_not_exists: true do |t|
      t.string :title, null: false
      t.text :description, null: false
      t.decimal :price, precision: 10, scale: 2, default: 0
      t.string :status, null: false, default: "pending"
      t.references :user, null: false, foreign_key: true
      t.timestamps
    end
  end
end
