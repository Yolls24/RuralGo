# db/migrate/20251014114310_create_service_requests.rb
class CreateServiceRequests < ActiveRecord::Migration[8.0]
  def change
    create_table :service_requests do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title, null: false
      t.text :description, null: false
      t.decimal :price, precision: 8, scale: 2
      t.string :status, default: "pending"
      t.string :location
      t.float :latitude
      t.float :longitude

      t.timestamps
    end
  end
end

