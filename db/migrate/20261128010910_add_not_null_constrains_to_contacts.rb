class AddNotNullConstrainsToContacts < ActiveRecord::Migration[8.1]
  def change
    change_column_null :contacts, :name, false
    change_column_null :contacts, :email, false
    change_column_null :contacts, :phone, false
  end
end
