class AddDescriptionToAppointments < ActiveRecord::Migration[8.0]
  def change
    add_column :appointments, :description, :text
  end
end
