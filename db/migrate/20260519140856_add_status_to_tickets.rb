class AddStatusToTickets < ActiveRecord::Migration[8.1]
  def change
    add_column :tickets, :status, :string
  end
end
