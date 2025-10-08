class AddEmployeeidtoUser < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :employee_id, :string
  end
end
