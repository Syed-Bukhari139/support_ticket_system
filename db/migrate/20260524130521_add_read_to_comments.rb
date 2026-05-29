class AddReadToComments < ActiveRecord::Migration[8.1]
  def change
    add_column :comments, :read, :boolean
  end
end
